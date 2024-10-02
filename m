From: "21paradox" <1036339815@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/installer/cd-dvd: loadfont check before gfxterm, to prevent crash in nonuefi graphic card platform
Date: Wed, 02 Oct 2024 03:55:41 +0000
Message-ID: <345829.patch.cd4c7e883460@nixpkgs.nixlore.dev>
In-Reply-To: <345829@nixpkgs.nixlore.dev>
References: <345829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345829/commits/cd4c7e883460b79c00462b8b7312b728c64b2fc2
X-GitHub-Login: 21paradox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/installer/cd-dvd/iso-image.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
index 2aa8899e5b35..6d8170da12d1 100644
--- a/nixos/modules/installer/cd-dvd/iso-image.nix
+++ b/nixos/modules/installer/cd-dvd/iso-image.nix
@@ -175,7 +175,6 @@ let
     # Search using a "marker file"
     search --set=root --file /EFI/nixos-installer-image
 
-    insmod gfxterm
     insmod png
     set gfxpayload=keep
     set gfxmode=${lib.concatStringsSep "," [
@@ -197,7 +196,15 @@ let
     ]}
 
     if [ "\$textmode" == "false" ]; then
-      terminal_output gfxterm
+      if [ x\$feature_default_font_path = xy ] ; then
+        font=unicode
+      else
+        font=(\$root)/EFI/boot/unicode.pf2
+      fi
+      if loadfont $font; then
+        insmod gfxterm 
+        terminal_output gfxterm
+      fi
       terminal_input  console
     else
       terminal_output console
