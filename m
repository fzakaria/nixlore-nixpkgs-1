From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] ghostty: fix split outputs on darwin
Date: Tue, 31 Dec 2024 00:47:14 +0000
Message-ID: <369529.patch.f7d7fee2bd45@nixpkgs.nixlore.dev>
In-Reply-To: <369529@nixpkgs.nixlore.dev>
References: <369529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369529/commits/f7d7fee2bd458a1ca375aa3baf13bc49e2df7d0b
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously these split outputs were pointless as they were symlinks to
the base (binary) derivation -- requiring you to download the full
closure for any given output
---
 pkgs/by-name/gh/ghostty/darwin.nix | 41 ++++++++++++++++++++++--------
 1 file changed, 31 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/gh/ghostty/darwin.nix b/pkgs/by-name/gh/ghostty/darwin.nix
index 72c901ccaafa..4c48438fa669 100644
--- a/pkgs/by-name/gh/ghostty/darwin.nix
+++ b/pkgs/by-name/gh/ghostty/darwin.nix
@@ -28,26 +28,47 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  /**
+    Ghostty really likes all of it's resources to be in the same directory, so link them back after we split them
+
+    - https://github.com/ghostty-org/ghostty/blob/4b4d4062dfed7b37424c7210d1230242c709e990/src/os/resourcesdir.zig#L11-L52
+    - https://github.com/ghostty-org/ghostty/blob/4b4d4062dfed7b37424c7210d1230242c709e990/src/termio/Exec.zig#L745-L750
+    - https://github.com/ghostty-org/ghostty/blob/4b4d4062dfed7b37424c7210d1230242c709e990/src/termio/Exec.zig#L818-L834
+
+    terminfo and shell integration should also be installable on remote machines
+
+    ```nix
+    { pkgs, ... }: {
+      environment.systemPackages = [ pkgs.ghostty.terminfo ];
+
+      programs.bash = {
+        interactiveShellInit = ''
+          if [[ "$TERM" == "xterm-ghostty" ]]; then
+            builtin source ${pkgs.ghostty.shell_integration}/bash/ghostty.bash
+          fi
+        '';
+      };
+    }
+    ```
+  */
   postFixup =
     let
       resources = "$out/Applications/Ghostty.app/Contents/Resources";
     in
     ''
       mkdir -p $man/share
-      ln -s ${resources}/man $man/share/man
+      mv ${resources}/man $man/share/man
+      ln -s $man/share/man ${resources}/man
 
       mkdir -p $terminfo/share
-      ln -s ${resources}/terminfo $terminfo/share/terminfo
+      mv ${resources}/terminfo $terminfo/share/terminfo
+      ln -s $terminfo/share/terminfo ${resources}/terminfo
 
-      mkdir -p $shell_integration
-      for folder in "${resources}/ghostty/shell-integration"/*; do
-        ln -s $folder $shell_integration/$(basename "$folder")
-      done
+      mv ${resources}/shell-integration $shell_integration
+      ln -s $shell_integration ${resources}/shell-integration
 
-      mkdir -p $vim
-      for folder in "${resources}/vim/vimfiles"/*; do
-        ln -s $folder $vim/$(basename "$folder")
-      done
+      mv ${resources}/vim/vimfiles $vim
+      ln -s $vim ${resources}/vim/vimfiles
     '';
 
   meta = {
