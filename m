From: "21paradox" <1036339815@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/installer/cd-dvd: loadfont check before gfxterm, to prevent crash in nonuefi graphic card platform
Date: Wed, 02 Oct 2024 05:26:16 +0000
Message-ID: <345848.patch.dc237412ca91@nixpkgs.nixlore.dev>
In-Reply-To: <345848@nixpkgs.nixlore.dev>
References: <345848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345848/commits/dc237412ca910ca37e084490cdec58e19ead912d
X-GitHub-Login: 21paradox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/installer/cd-dvd/iso-image.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
index 2aa8899e5b35..03d4742b3388 100644
--- a/nixos/modules/installer/cd-dvd/iso-image.nix
+++ b/nixos/modules/installer/cd-dvd/iso-image.nix
@@ -175,7 +175,6 @@ let
     # Search using a "marker file"
     search --set=root --file /EFI/nixos-installer-image
 
-    insmod gfxterm
     insmod png
     set gfxpayload=keep
     set gfxmode=${lib.concatStringsSep "," [
@@ -197,7 +196,10 @@ let
     ]}
 
     if [ "\$textmode" == "false" ]; then
-      terminal_output gfxterm
+      if loadfont (\$root)/EFI/BOOT/grub-theme/dejavu.pf2; then
+        insmod gfxterm
+        terminal_output gfxterm
+      fi
       terminal_input  console
     else
       terminal_output console
