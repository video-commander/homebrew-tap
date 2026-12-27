class FfmpegVc < Formula
  desc "Portable static FFmpeg with x264, x265, SVT-AV1, dav1d, zimg and libass"
  homepage "https://github.com/video-commander/ffmpeg-builder"
  version "9.0.3"
  license "GPL-3.0-or-later"

  if Hardware::CPU.arm?
    url "https://github.com/video-commander/ffmpeg-builder/releases/download/v9.0.3/ffmpeg-9.0.3-macos-arm64.zip"
    sha256 "f62f635ebb4a31f46fbabad5949be917e1947be087ca3505a895564fb1f84b2c"
  else
    url "https://github.com/video-commander/ffmpeg-builder/releases/download/v9.0.3/ffmpeg-9.0.3-macos-x86_64.zip"
    sha256 "79c4180665ee2776e571fcc46d256f0edecd5a87db7235fe34162619c88a34fe"
  end

  livecheck do
    url :stable
    strategy :github_latest
  end

  depends_on :macos

  conflicts_with "ffmpeg", because: "both install ffmpeg and ffprobe binaries"

  def install
    # Homebrew strips the archive's single top-level directory.
    bin.install Dir["bin/*"]
    pkgshare.install "LICENSES", "configure-flags.txt"
  end

  test do
    ffmpeg_version = version.to_s.sub(/-\d+$/, "")
    assert_match "ffmpeg version #{ffmpeg_version}", shell_output("#{bin}/ffmpeg -version")
    assert_match "--enable-libdav1d", shell_output("#{bin}/ffmpeg -hide_banner -buildconf 2>&1")
    assert_match "--enable-libzimg", shell_output("#{bin}/ffprobe -hide_banner -buildconf 2>&1")
  end
end
