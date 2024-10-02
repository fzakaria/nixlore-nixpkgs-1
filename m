From: "21paradox" <1036339815@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/installer/cd-dvd: fontload code combine
Date: Wed, 02 Oct 2024 17:44:20 +0000
Message-ID: <345984.patch.3291e126368c@nixpkgs.nixlore.dev>
In-Reply-To: <345984@nixpkgs.nixlore.dev>
References: <345984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345984/commits/3291e126368c5ea7957dda12d9e7d593de618ca1
X-GitHub-Login: 21paradox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/installer/cd-dvd/iso-image.nix | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
index c54ee5b56b20..9c1ff838b076 100644
--- a/nixos/modules/installer/cd-dvd/iso-image.nix
+++ b/nixos/modules/installer/cd-dvd/iso-image.nix
@@ -201,7 +201,11 @@ let
       # Sets theme.
       set theme=(\$root)/EFI/BOOT/grub-theme/theme.txt
       # Load theme fonts
-      $(find ${config.isoImage.grubTheme} -iname '*.pf2' -printf "loadfont (\$root)/EFI/BOOT/grub-theme/%P\n")
+      set loadfontdone=false
+      $(find ${config.isoImage.grubTheme} -iname '*.pf2' -printf "if loadfont (\$root)/EFI/BOOT/grub-theme/%P; then set loadfontdone=true; fi\n")
+      if [ "\$loadfontdone" == "false" ]; then
+        loadfont (\$root)/EFI/BOOT/unicode.pf2
+      fi
     '' else ''
       if background_image (\$root)/EFI/BOOT/efi-background.png; then
         # Black background means transparent background when there
@@ -215,13 +219,6 @@ let
       fi
     ''}
 
-    set loadfontdone=false
-    $(find ${config.isoImage.grubTheme} -iname '*.pf2' -printf "if loadfont (\$root)/EFI/BOOT/grub-theme/%P; then set loadfontdone=true; fi\n")
-
-    if [ "\$loadfontdone" == "false" ]; then
-      loadfont (\$root)/EFI/BOOT/unicode.pf2
-    fi
-
     if [ "\$textmode" == "false" ]; then
       insmod gfxterm
       terminal_output gfxterm
