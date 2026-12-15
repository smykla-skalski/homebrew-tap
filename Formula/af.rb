# typed: false
# frozen_string_literal: true

class Af < Formula
  desc "Afrael's CLI tool"
  homepage "https://github.com/smykla-skalski/af"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/smykla-skalski/af/releases/download/v0.11.181/af_0.11.181_darwin_amd64.tar.gz"
      sha256 "d5dc866608a6566222d018a611cbe75255f29c84258ebc5f979c17b6f741e0ef"
    end
    if Hardware::CPU.arm?
      url "https://github.com/smykla-skalski/af/releases/download/v0.11.181/af_0.11.181_darwin_arm64.tar.gz"
      sha256 "79ea3ffa9685501fb096cc01574357f27646d8e8f61f4cf8f0b5adbea110665f"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/smykla-skalski/af/releases/download/v0.11.181/af_0.11.181_linux_amd64.tar.gz"
      sha256 "8f5be98e89603ecf2ca901c87ca1c79c0a904718d2ed2cdf925fe582d6c98cd5"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/smykla-skalski/af/releases/download/v0.11.181/af_0.11.181_linux_arm64.tar.gz"
      sha256 "c4255939eca0d1400932dae03af1139957b3e69b1f74d79e280d3a04edceb478"
    end
  end

  def install
    bin.install "af"
    bash_completion.install "completions/af.bash" => "af"
    fish_completion.install "completions/af.fish"
    zsh_completion.install "completions/_af"
    man1.install "af.1"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/af --version")
  end
end
