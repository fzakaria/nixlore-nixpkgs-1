From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/41] Use GRUB's built-in SBAT functionality which works just fine
Date: Mon, 11 Dec 2023 15:09:21 +0000
Message-ID: <273567.patch.eb464d990d4e@nixpkgs.nixlore.dev>
In-Reply-To: <273567@nixpkgs.nixlore.dev>
References: <273567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273567/commits/eb464d990d4e87943765e728edc80fe0ce6cf33a
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/installer/cd-dvd/iso-image.nix | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
index c256b0a35c08..c242169db0ae 100644
--- a/nixos/modules/installer/cd-dvd/iso-image.nix
+++ b/nixos/modules/installer/cd-dvd/iso-image.nix
@@ -310,9 +310,15 @@ let
     done
 
     bootefi_path=$out/EFI/boot/boot${targetArch}.efi
+
+    cat >>sbat.csv <<EOF
+    sbat,1,SBAT Version,sbat,1,https://github.com/rhboot/shim/blob/main/SBAT.md
+    shim,1,UEFI shim,shim,16,https://github.com/rhboot/shim
+    EOF
     # Make our own efi program, we can't rely on "grub-install" since it seems to
     # probe for devices, even with --skip-fs-probe.
     grub-mkimage \
+      --sbat=sbat.csv \
       --directory=${grubPkgs.grub2_efi}/lib/grub/${grubPkgs.grub2_efi.grubTarget} \
       -o grub-unsigned.efi \
       -p /EFI/boot \
@@ -326,14 +332,6 @@ let
         cp grub-unsigned.efi $bootefi_path
       '' else ''
         set -x
-        cat >>sbat.csv <<EOF
-        sbat,1,SBAT Version,sbat,1,https://github.com/rhboot/shim/blob/main/SBAT.md
-        shim,1,UEFI shim,shim,16,https://github.com/rhboot/shim
-        EOF
-        cp grub-unsigned.efi $out/EFI/boot/grub-no-sbat.efi
-        # With this command as is, shim seems to be happy to load the SBAT, but
-        # booting it fails ("Section 0 is inside image headers // Malformed section header")
-        #objcopy --set-section-alignment .sbat=512 --set-section-flags .sbat=noload --add-section .sbat=sbat.csv grub-unsigned.efi
         sbsign \
           --cert ${config.secureboot.signingCertificate} \
           --output $out/EFI/boot/grub${targetArch}.efi \
