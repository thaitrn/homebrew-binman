class Binman < Formula
  desc "Terminal macOS app uninstaller — uninstall apps completely + clean system junk"
  homepage "https://github.com/thaitrn/binman"
  version "0.1.0"
  license "MIT"

  on_arm do
    url "https://github.com/thaitrn/binman/releases/download/v0.1.0/binman_Darwin_arm64.tar.gz"
    sha256 "eb4b7481bdebab9896d0a25bd86212cbd20eeb3ca58f2750b3de006421ff8e4f"
  end

  on_intel do
    url "https://github.com/thaitrn/binman/releases/download/v0.1.0/binman_Darwin_x86_64.tar.gz"
    sha256 "5fdbbf4c7076262abe4525c4e1f4f35fea3a075dbd0c88ae699469e059c78de9"
  end

  def install
    bin.install "binman"
  end

  test do
    assert_match "binman version", shell_output("#{bin}/binman --version")
  end
end
