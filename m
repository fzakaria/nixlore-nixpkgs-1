From: "21paradox" <1036339815@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/installer/cd-dvd: loadfont check before gfxterm init, to prevent crash in nonuefi graphic card platform
Date: Wed, 02 Oct 2024 17:44:18 +0000
Message-ID: <345984.patch.1d8547aec7da@nixpkgs.nixlore.dev>
In-Reply-To: <345984@nixpkgs.nixlore.dev>
References: <345984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345984/commits/1d8547aec7daf3d7d70e82eace59207ff9aa78d7
X-GitHub-Login: 21paradox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/installer/cd-dvd/iso-image.nix | 33 +++++++++++++-------
 1 file changed, 21 insertions(+), 12 deletions(-)

diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
index 2aa8899e5b35..45c3a02e2de8 100644
--- a/nixos/modules/installer/cd-dvd/iso-image.nix
+++ b/nixos/modules/installer/cd-dvd/iso-image.nix
@@ -175,7 +175,6 @@ let
     # Search using a "marker file"
     search --set=root --file /EFI/nixos-installer-image
 
-    insmod gfxterm
     insmod png
     set gfxpayload=keep
     set gfxmode=${lib.concatStringsSep "," [
@@ -196,16 +195,6 @@ let
       "auto"
     ]}
 
-    if [ "\$textmode" == "false" ]; then
-      terminal_output gfxterm
-      terminal_input  console
-    else
-      terminal_output console
-      terminal_input  console
-      # Sets colors for console term.
-      set menu_color_normal=cyan/blue
-      set menu_color_highlight=white/blue
-    fi
 
     ${ # When there is a theme configured, use it, otherwise use the background image.
     if config.isoImage.grubTheme != null then ''
@@ -214,7 +203,7 @@ let
       # Load theme fonts
       $(find ${config.isoImage.grubTheme} -iname '*.pf2' -printf "loadfont (\$root)/EFI/BOOT/grub-theme/%P\n")
     '' else ''
-      if background_image (\$root)/EFI/BOOT/efi-background.png; then
+    if background_image (\$root)/EFI/BOOT/efi-background.png; then
         # Black background means transparent background when there
         # is a background image set... This seems undocumented :(
         set color_normal=black/black
@@ -225,6 +214,26 @@ let
         set menu_color_highlight=white/blue
       fi
     ''}
+
+    set loadfontdone=false
+    $(find ${config.isoImage.grubTheme} -iname '*.pf2' -printf "if loadfont (\$root)/EFI/BOOT/grub-theme/%P; then set loadfontdone=true; fi\n")
+
+    if [ "\$loadfontdone" == "false" ]; then
+      loadfont (\$root)/EFI/BOOT/unicode.pf2
+    fi
+
+    if [ "\$textmode" == "false" ]; then
+      insmod gfxterm
+      terminal_output gfxterm
+      terminal_input  console
+    else
+      terminal_output console
+      terminal_input  console
+      # Sets colors for console term.
+      set menu_color_normal=cyan/blue
+      set menu_color_highlight=white/blue
+    fi
+
   '';
 
   # The EFI boot image.
