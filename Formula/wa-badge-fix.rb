class WaBadgeFix < Formula
  desc "Make WhatsApp's Dock badge count only genuinely unread chats"
  homepage "https://github.com/younes0/wa-badge-fix"
  url "https://github.com/younes0/wa-badge-fix/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "006a52ab2849983924775c297aba22532bbb10956c06902c94761220fb886bf7"
  license "MIT"
  head "https://github.com/younes0/wa-badge-fix.git", branch: "main"

  depends_on arch: :arm64
  depends_on :macos

  def install
    system "./build.sh", prefix
    bin.install_symlink prefix/"WA Badge Fix.app/Contents/MacOS/wa-badge-fix"
  end

  service do
    run opt_prefix/"WA Badge Fix.app/Contents/MacOS/wa-badge-fix"
    keep_alive successful_exit: false
    process_type :interactive
    log_path var/"log/wa-badge-fix.log"
    error_log_path var/"log/wa-badge-fix.log"
  end

  def caveats
    <<~EOS
      Start the agent (now and at every login):
        brew services start wa-badge-fix

      Then give it Full Disk Access, which it needs to read WhatsApp's unread counters:
        open -R "#{opt_prefix}/WA Badge Fix.app"
      and drag "WA Badge Fix" into
        System Settings > Privacy & Security > Full Disk Access

      Keep badges enabled in System Settings > Notifications > WhatsApp.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wa-badge-fix --version")
  end
end
