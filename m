From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] ghostty: combine darwin & linux postFixup phases
Date: Tue, 31 Dec 2024 00:47:15 +0000
Message-ID: <369529.patch.360deb023948@nixpkgs.nixlore.dev>
In-Reply-To: <369529@nixpkgs.nixlore.dev>
References: <369529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369529/commits/360deb023948e27ccbe37945a2d7a3b69f60b00e
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These do basically the same thing already, and combining them helps us
ensure the output behavior is the same across platforms
---
 pkgs/by-name/gh/ghostty/darwin.nix  | 51 +++++------------------------
 pkgs/by-name/gh/ghostty/linux.nix   | 42 +++---------------------
 pkgs/by-name/gh/ghostty/package.nix | 39 ++++++++++++++++++++++
 3 files changed, 53 insertions(+), 79 deletions(-)

diff --git a/pkgs/by-name/gh/ghostty/darwin.nix b/pkgs/by-name/gh/ghostty/darwin.nix
index 4c48438fa669..868b514cd47a 100644
--- a/pkgs/by-name/gh/ghostty/darwin.nix
+++ b/pkgs/by-name/gh/ghostty/darwin.nix
@@ -28,48 +28,15 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  /**
-    Ghostty really likes all of it's resources to be in the same directory, so link them back after we split them
-
-    - https://github.com/ghostty-org/ghostty/blob/4b4d4062dfed7b37424c7210d1230242c709e990/src/os/resourcesdir.zig#L11-L52
-    - https://github.com/ghostty-org/ghostty/blob/4b4d4062dfed7b37424c7210d1230242c709e990/src/termio/Exec.zig#L745-L750
-    - https://github.com/ghostty-org/ghostty/blob/4b4d4062dfed7b37424c7210d1230242c709e990/src/termio/Exec.zig#L818-L834
-
-    terminfo and shell integration should also be installable on remote machines
-
-    ```nix
-    { pkgs, ... }: {
-      environment.systemPackages = [ pkgs.ghostty.terminfo ];
-
-      programs.bash = {
-        interactiveShellInit = ''
-          if [[ "$TERM" == "xterm-ghostty" ]]; then
-            builtin source ${pkgs.ghostty.shell_integration}/bash/ghostty.bash
-          fi
-        '';
-      };
-    }
-    ```
-  */
-  postFixup =
-    let
-      resources = "$out/Applications/Ghostty.app/Contents/Resources";
-    in
-    ''
-      mkdir -p $man/share
-      mv ${resources}/man $man/share/man
-      ln -s $man/share/man ${resources}/man
-
-      mkdir -p $terminfo/share
-      mv ${resources}/terminfo $terminfo/share/terminfo
-      ln -s $terminfo/share/terminfo ${resources}/terminfo
-
-      mv ${resources}/shell-integration $shell_integration
-      ln -s $shell_integration ${resources}/shell-integration
-
-      mv ${resources}/vim/vimfiles $vim
-      ln -s $vim ${resources}/vim/vimfiles
-    '';
+  # For use in our shared postFixup
+  resourceDir = "${placeholder "out"}/Applications/Ghostty.app/Contents/Resources";
+
+  # Usually the multiple-outputs hook would take care of this, but
+  # our manpages are in the .app bundle
+  preFixup = ''
+    mkdir -p $man/share
+    mv $resourceDir/man $man/share/man
+  '';
 
   meta = {
     sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
diff --git a/pkgs/by-name/gh/ghostty/linux.nix b/pkgs/by-name/gh/ghostty/linux.nix
index 68ab956772f3..c9ae77bf9723 100644
--- a/pkgs/by-name/gh/ghostty/linux.nix
+++ b/pkgs/by-name/gh/ghostty/linux.nix
@@ -110,43 +110,11 @@ stdenv.mkDerivation (finalAttrs: {
   # Unit tests currently fail inside the sandbox
   doCheck = false;
 
-  /**
-    Ghostty really likes all of it's resources to be in the same directory, so link them back after we split them
-
-    - https://github.com/ghostty-org/ghostty/blob/4b4d4062dfed7b37424c7210d1230242c709e990/src/os/resourcesdir.zig#L11-L52
-    - https://github.com/ghostty-org/ghostty/blob/4b4d4062dfed7b37424c7210d1230242c709e990/src/termio/Exec.zig#L745-L750
-    - https://github.com/ghostty-org/ghostty/blob/4b4d4062dfed7b37424c7210d1230242c709e990/src/termio/Exec.zig#L818-L834
-
-    terminfo and shell integration should also be installable on remote machines
-
-    ```nix
-    { pkgs, ... }: {
-      environment.systemPackages = [ pkgs.ghostty.terminfo ];
-
-      programs.bash = {
-        interactiveShellInit = ''
-          if [[ "$TERM" == "xterm-ghostty" ]]; then
-            builtin source ${pkgs.ghostty.shell_integration}/bash/ghostty.bash
-          fi
-        '';
-      };
-    }
-    ```
-  */
-  postFixup = ''
-    ln -s $man/share/man $out/share/man
-
-    moveToOutput share/terminfo $terminfo
-    ln -s $terminfo/share/terminfo $out/share/terminfo
-
-    mv $out/share/ghostty/shell-integration $shell_integration
-    ln -s $shell_integration $out/share/ghostty/shell-integration
-
-    mv $out/share/vim/vimfiles $vim
-    rmdir $out/share/vim
-    ln -s $vim $out/share/vim-plugins
-
-    remove-references-to -t ${finalAttrs.deps} $out/bin/.ghostty-wrapped
+  # For use in our shared postFixup
+  resourceDir = "${placeholder "out"}/share";
+
+  preFixup = ''
+    remove-references-to -t ${finalAttrs.deps} $out/bin/ghostty
   '';
 
   nativeInstallCheckInputs = [
diff --git a/pkgs/by-name/gh/ghostty/package.nix b/pkgs/by-name/gh/ghostty/package.nix
index 335aadffea68..46bed4c6aceb 100644
--- a/pkgs/by-name/gh/ghostty/package.nix
+++ b/pkgs/by-name/gh/ghostty/package.nix
@@ -21,6 +21,45 @@ package.overrideAttrs (
       "vim"
     ];
 
+    /**
+      Ghostty really likes all of it's resources to be in the same directory, so link them back after we split them
+
+      - https://github.com/ghostty-org/ghostty/blob/4b4d4062dfed7b37424c7210d1230242c709e990/src/os/resourcesdir.zig#L11-L52
+      - https://github.com/ghostty-org/ghostty/blob/4b4d4062dfed7b37424c7210d1230242c709e990/src/termio/Exec.zig#L745-L750
+      - https://github.com/ghostty-org/ghostty/blob/4b4d4062dfed7b37424c7210d1230242c709e990/src/termio/Exec.zig#L818-L834
+
+      terminfo and shell integration should also be installable on remote machines
+
+      ```nix
+      { pkgs, ... }: {
+        environment.systemPackages = [ pkgs.ghostty.terminfo ];
+
+        programs.bash = {
+          interactiveShellInit = ''
+            if [[ "$TERM" == "xterm-ghostty" ]]; then
+              builtin source ${pkgs.ghostty.shell_integration}/bash/ghostty.bash
+            fi
+          '';
+        };
+      }
+      ```
+    */
+    postFixup = ''
+      ln -s $man/share/man $resourceDir/man
+
+      mkdir -p $terminfo/share
+      mv $resourceDir/terminfo $terminfo/share/terminfo
+      ln -s $terminfo/share/terminfo $resourceDir/terminfo
+
+      mv $resourceDir/ghostty/shell-integration $shell_integration
+      ln -s $shell_integration $resourceDir/ghostty/shell-integration
+
+      mv $resourceDir/vim/vimfiles $vim
+      rmdir $resourceDir/vim
+      mkdir -p $out/share
+      ln -s $vim $out/share/vim-plugins
+    '';
+
     # Point `nix edit`, etc. to the file that defines the attribute
     pos = builtins.unsafeGetAttrPos "src" finalAttrs;
 
