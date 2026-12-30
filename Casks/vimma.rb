cask "vimma" do
  version "0.1.36"
  sha256 "831d65f745e02b15328a13b8114370b2a169f65125c1803ce6275d8752ac3379"

  url "https://github.com/vimma-browser/vimma/releases/download/v#{version}/vimma-#{version}-macos-aarch64.dmg"
  name "Vimma"
  desc "Keyboard-first web browser built on Firefox"
  homepage "https://github.com/vimma-browser/vimma"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Vimma.app"
  binary "#{appdir}/Vimma.app/Contents/Resources/bin/vimma"
  binary "#{appdir}/Vimma.app/Contents/MacOS/vimma-ctl"
  binary "#{appdir}/Vimma.app/Contents/Resources/vimma-open"

  uninstall quit: "dev.vimma.browser"

  zap trash: [
    "~/Library/Application Support/Vimma",
    "~/Library/Caches/Vimma",
    "~/Library/Preferences/dev.vimma.browser.plist",
    "~/Library/Saved Application State/dev.vimma.browser.savedState",
  ]
end
