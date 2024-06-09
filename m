From: "Maxwell Clarke" <maxeonyx@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/plymouth: Fix watermark.png not showing.
Date: Sun, 09 Jun 2024 22:54:08 +0000
Message-ID: <318642.patch.d2922b695913@nixpkgs.nixlore.dev>
In-Reply-To: <318642@nixpkgs.nixlore.dev>
References: <318642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318642/commits/d2922b695913c84dce41c9dfc49fd0c8381e4c62
X-GitHub-Login: maxeonyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the default bgrt theme, the bgrt.plymouth file in the root filesystem was unpatched,
referencing ImageDir=`pkgs.plymouth`/themes/spinner instead of `plymouthLogos`/spinner.
This should have been fine as the file was correct in the initrd, however plymouth
clearly isn't finding the watermark.png from the initrd.

This fixes the immediate issue, however.
---
 nixos/modules/system/boot/plymouth.nix | 59 +++++++++++++-------------
 1 file changed, 30 insertions(+), 29 deletions(-)

diff --git a/nixos/modules/system/boot/plymouth.nix b/nixos/modules/system/boot/plymouth.nix
index 4fed6335f742..0f2375ae7950 100644
--- a/nixos/modules/system/boot/plymouth.nix
+++ b/nixos/modules/system/boot/plymouth.nix
@@ -38,13 +38,40 @@ let
   '';
 
   themesEnv = pkgs.buildEnv {
-    name = "plymouth-themes";
+    name = "plymouth-with-themes";
     paths = [
       plymouth
       plymouthLogos
     ] ++ cfg.themePackages;
   };
 
+  plymouthThemes = pkgs.runCommand "plymouth-themes" {} ''
+    # Check if the actual requested theme is here
+    if [[ ! -d ${themesEnv}/share/plymouth/themes/${cfg.theme} ]]; then
+        echo "The requested theme: ${cfg.theme} is not provided by any of the packages in boot.plymouth.themePackages"
+        exit 1
+    fi
+
+    mkdir -p $out/${cfg.theme}
+    cp -r ${themesEnv}/share/plymouth/themes/${cfg.theme}/* $out/${cfg.theme}
+    # Copy more themes if the theme depends on others
+    for theme in $(grep -hRo '/share/plymouth/themes/.*$' $out | xargs -n1 basename); do
+        if [[ -d "${themesEnv}/share/plymouth/themes/$theme" ]]; then
+            if [[ ! -d "$out/$theme" ]]; then
+              echo "Adding dependent theme: $theme"
+              mkdir -p "$out/$theme"
+              cp -r "${themesEnv}/share/plymouth/themes/$theme"/* "$out/$theme"
+            fi
+        else
+          echo "Missing theme dependency: $theme"
+        fi
+    done
+    # Fixup references
+    for theme in $out/*/*.plymouth; do
+      sed -i "s,${builtins.storeDir}/.*/share/plymouth/themes,$out," "$theme"
+    done
+  '';
+
   configFile = pkgs.writeText "plymouthd.conf" ''
     [Daemon]
     ShowDelay=0
@@ -133,7 +160,7 @@ in
     environment.etc."plymouth/plymouthd.conf".source = configFile;
     environment.etc."plymouth/plymouthd.defaults".source = "${plymouth}/share/plymouth/plymouthd.defaults";
     environment.etc."plymouth/logo.png".source = cfg.logo;
-    environment.etc."plymouth/themes".source = "${themesEnv}/share/plymouth/themes";
+    environment.etc."plymouth/themes".source = plymouthThemes;
     # XXX: Needed because we supply a different set of plugins in initrd.
     environment.etc."plymouth/plugins".source = "${plymouth}/lib/plymouth";
 
@@ -189,33 +216,7 @@ in
           # useless in the initrd, and adds several megabytes to the closure
           rm $out/renderers/x11.so
         '';
-        "/etc/plymouth/themes".source = pkgs.runCommand "plymouth-initrd-themes" {} ''
-          # Check if the actual requested theme is here
-          if [[ ! -d ${themesEnv}/share/plymouth/themes/${cfg.theme} ]]; then
-              echo "The requested theme: ${cfg.theme} is not provided by any of the packages in boot.plymouth.themePackages"
-              exit 1
-          fi
-
-          mkdir -p $out/${cfg.theme}
-          cp -r ${themesEnv}/share/plymouth/themes/${cfg.theme}/* $out/${cfg.theme}
-          # Copy more themes if the theme depends on others
-          for theme in $(grep -hRo '/share/plymouth/themes/.*$' $out | xargs -n1 basename); do
-              if [[ -d "${themesEnv}/share/plymouth/themes/$theme" ]]; then
-                  if [[ ! -d "$out/$theme" ]]; then
-                    echo "Adding dependent theme: $theme"
-                    mkdir -p "$out/$theme"
-                    cp -r "${themesEnv}/share/plymouth/themes/$theme"/* "$out/$theme"
-                  fi
-              else
-                echo "Missing theme dependency: $theme"
-              fi
-          done
-          # Fixup references
-          for theme in $out/*/*.plymouth; do
-            sed -i "s,${builtins.storeDir}/.*/share/plymouth/themes,$out," "$theme"
-          done
-        '';
-
+        "/etc/plymouth/themes".source = plymouthThemes;
         # Fonts
         "/etc/plymouth/fonts".source = pkgs.runCommand "plymouth-initrd-fonts" {} ''
           mkdir -p $out
