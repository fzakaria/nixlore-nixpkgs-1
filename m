From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/41] Remove nomodeset hack (auxiliary UKIs don't work like that)
Date: Mon, 11 Dec 2023 15:09:39 +0000
Message-ID: <273567.patch.281a76d84e76@nixpkgs.nixlore.dev>
In-Reply-To: <273567@nixpkgs.nixlore.dev>
References: <273567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273567/commits/281a76d84e76bba0d9723015e9451a683990ec49
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/installer/cd-dvd/iso-image.nix | 9 ---------
 1 file changed, 9 deletions(-)

diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
index 944a00a04d19..cca54b3e2ae8 100644
--- a/nixos/modules/installer/cd-dvd/iso-image.nix
+++ b/nixos/modules/installer/cd-dvd/iso-image.nix
@@ -206,10 +206,6 @@ let
     ${pkgs.buildPackages.ukify}/lib/systemd/ukify "''${args[@]}"
   '';
 
-  nomodesetCmdlineEfi = pkgs.runCommand "nomodeset.efi" {} ''
-    ${pkgs.buildPackages.ukify}/lib/systemd/ukify build --cmdline nomodeset --output $out --sbat ${config.secureboot.sbat}
-  '';
-
 
   grubPkgs = if config.boot.loader.grub.forcei686 then pkgs.pkgsi686Linux else pkgs;
 
@@ -383,7 +379,6 @@ let
     ''}
 
     cp ${maybeSignFile "${uki}/uki.efi"} $out/EFI/boot/uki.efi
-    cp ${maybeSignFile "${nomodesetCmdlineEfi}"} $out/EFI/boot/nomodeset.efi
 
     cat <<EOF > $out/EFI/boot/grub.cfg
 
@@ -426,10 +421,6 @@ let
     menuentry "Secure Boot" {
       chainloader /EFI/boot/uki.efi
     }
-    menuentry "Secure Boot nomodeset" {
-      chainloader /EFI/boot/nomodeset.efi
-      chainloader /EFI/boot/uki.efi
-    }
     ${buildMenuGrub2}
     submenu "HiDPI, Quirks and Accessibility" --class hidpi --class submenu {
       ${grubMenuCfg}
