From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Revert "fzf: remove fzf-share helper"
Date: Wed, 10 Apr 2024 21:06:32 +0000
Message-ID: <303213.patch.15ed0d212574@nixpkgs.nixlore.dev>
In-Reply-To: <303213@nixpkgs.nixlore.dev>
References: <303213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303213/commits/15ed0d212574c950e94e56f7ad7ec3c33ee8f772
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 1035a9efdfe4456f224a92ed133cf0605b9eb821.
---
 pkgs/tools/misc/fzf/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/tools/misc/fzf/default.nix b/pkgs/tools/misc/fzf/default.nix
index 9f6d94a83920..e2ae52985a50 100644
--- a/pkgs/tools/misc/fzf/default.nix
+++ b/pkgs/tools/misc/fzf/default.nix
@@ -1,6 +1,7 @@
 { lib
 , buildGoModule
 , fetchFromGitHub
+, runtimeShell
 , installShellFiles
 , bc
 , ncurses
@@ -64,6 +65,14 @@ buildGoModule rec {
       status is-interactive; or exit 0
       fzf_key_bindings
     EOF
+
+    cat <<SCRIPT > $out/bin/fzf-share
+    #!${runtimeShell}
+    # Run this script to find the fzf shared folder where all the shell
+    # integration scripts are living.
+    echo $out/share/fzf
+    SCRIPT
+    chmod +x $out/bin/fzf-share
   '';
 
   passthru.tests.version = testers.testVersion {
