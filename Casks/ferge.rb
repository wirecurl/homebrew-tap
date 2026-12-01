cask "ferge" do
  version "0.2.0"
  sha256 "a32c5a4c10391a4b92de617ed6dc36c9cadd095a382b377a3949b9a220317a8e"

  url "https://github.com/wirecurl/ferge/releases/download/v#{version}/ferge-#{version}-macos.dmg"
  name "ferge"
  desc "Fast, keyboard-first file transfer client"
  homepage "https://github.com/wirecurl/ferge"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "ferge.app"
  binary "#{appdir}/ferge.app/Contents/MacOS/ferge"

  zap trash: "~/Library/Application Support/ferge"

  caveats <<~EOS
    ferge is not signed with an Apple Developer ID yet, so macOS asks before
    its first start: open ferge once, then allow it under System Settings >
    Privacy & Security > "Open Anyway".
  EOS
end
