From: "GetPsyched" <priyanshu@getpsyched.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] weechatScripts.signal: init at unstable-2024-01-06
Date: Mon, 08 Jan 2024 09:07:07 +0000
Message-ID: <279559.patch.e989fb1a220d@nixpkgs.nixlore.dev>
In-Reply-To: <279559@nixpkgs.nixlore.dev>
References: <279559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279559/commits/e989fb1a220dac38c9c29c015ac3bab657360da8
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../irc/weechat/scripts/signal/default.nix    | 26 +++++++++++++++++++
 1 file changed, 26 insertions(+)
 create mode 100644 pkgs/applications/networking/irc/weechat/scripts/signal/default.nix

diff --git a/pkgs/applications/networking/irc/weechat/scripts/signal/default.nix b/pkgs/applications/networking/irc/weechat/scripts/signal/default.nix
new file mode 100644
index 000000000000..9ec7863ce25a
--- /dev/null
+++ b/pkgs/applications/networking/irc/weechat/scripts/signal/default.nix
@@ -0,0 +1,26 @@
+{ fetchFromGitHub, lib, stdenv, weechat }:
+
+stdenv.mkDerivation {
+  pname = "signal";
+  version = "unstable-2024-01-06";
+
+  src = fetchFromGitHub {
+    owner = "thefinn93";
+    repo = "signal-weechat";
+    rev = "87ffb9fd5228f0b7c66615057e76502adba1e00f";
+    hash = "sha256-cnvLduG7ivl5JjLfgaTgI4+tlYf1IAOZraE1/Ql0M1A=";
+  };
+
+  installPhase = ''
+    install -D signal.py $out/share/signal.py
+  '';
+  passthru.scripts = [ "signal.py" ];
+
+  meta = with lib; {
+    inherit (weechat.meta) platforms;
+    description = "Use Signal in WeeChat";
+    homepage = "https://github.com/thefinn93/signal-weechat";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ getpsyched ];
+  };
+}
