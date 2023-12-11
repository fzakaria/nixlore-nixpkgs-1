From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/41] add SBAT (doesn't actually work yet)
Date: Mon, 11 Dec 2023 15:09:20 +0000
Message-ID: <273567.patch.d61c59ce9139@nixpkgs.nixlore.dev>
In-Reply-To: <273567@nixpkgs.nixlore.dev>
References: <273567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273567/commits/d61c59ce913984ae1d3c194550f181993cb3b57b
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/installer/cd-dvd/iso-image.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
index 5d80fe0fb101..c256b0a35c08 100644
--- a/nixos/modules/installer/cd-dvd/iso-image.nix
+++ b/nixos/modules/installer/cd-dvd/iso-image.nix
@@ -236,7 +236,7 @@ let
   #  * Yes, the grubMenuCfg has to be repeated in all submenus. Otherwise you
   #    will get white-on-black console-like text on sub-menus. *sigh*
   efiDir = pkgs.runCommand "efi-directory" {
-    nativeBuildInputs = [ pkgs.buildPackages.grub2_efi pkgs.sbsigntool ];
+    nativeBuildInputs = [ pkgs.buildPackages.grub2_efi pkgs.buildPackages.sbsigntool pkgs.buildPackages.binutils ];
     strictDeps = true;
   } ''
     mkdir -p $out/EFI/boot/
@@ -326,6 +326,14 @@ let
         cp grub-unsigned.efi $bootefi_path
       '' else ''
         set -x
+        cat >>sbat.csv <<EOF
+        sbat,1,SBAT Version,sbat,1,https://github.com/rhboot/shim/blob/main/SBAT.md
+        shim,1,UEFI shim,shim,16,https://github.com/rhboot/shim
+        EOF
+        cp grub-unsigned.efi $out/EFI/boot/grub-no-sbat.efi
+        # With this command as is, shim seems to be happy to load the SBAT, but
+        # booting it fails ("Section 0 is inside image headers // Malformed section header")
+        #objcopy --set-section-alignment .sbat=512 --set-section-flags .sbat=noload --add-section .sbat=sbat.csv grub-unsigned.efi
         sbsign \
           --cert ${config.secureboot.signingCertificate} \
           --output $out/EFI/boot/grub${targetArch}.efi \
