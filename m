From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/41] Add hacky nomodeset entry (just trying to get this to work before replicating the whole menu)
Date: Mon, 11 Dec 2023 15:09:34 +0000
Message-ID: <273567.patch.c41fe42be1ad@nixpkgs.nixlore.dev>
In-Reply-To: <273567@nixpkgs.nixlore.dev>
References: <273567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273567/commits/c41fe42be1ad99c905a96dabe0901fecdc6d0069
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/installer/cd-dvd/iso-image.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
index a5d83fdf99b5..aa1154914ae6 100644
--- a/nixos/modules/installer/cd-dvd/iso-image.nix
+++ b/nixos/modules/installer/cd-dvd/iso-image.nix
@@ -206,6 +206,11 @@ let
     ${pkgs.buildPackages.ukify}/lib/systemd/ukify "''${args[@]}"
   '';
 
+  nomodesetCmdlineEfi = pkgs.runCommand "nomodeset.efi" {} ''
+    ${pkgs.buildPackages.ukify}/lib/systemd/ukify build --cmdline nomodeset --output $out --sbat ${./sbat.csv}
+  '';
+
+
   grubPkgs = if config.boot.loader.grub.forcei686 then pkgs.pkgsi686Linux else pkgs;
 
   grubMenuCfg = ''
@@ -378,6 +383,7 @@ let
     ''}
 
     cp ${maybeSignFile "${uki}/uki.efi"} $out/EFI/boot/uki.efi
+    cp ${maybeSignFile "${nomodesetCmdlineEfi}"} $out/EFI/boot/nomodeset.efi
 
     cat <<EOF > $out/EFI/boot/grub.cfg
 
@@ -420,6 +426,10 @@ let
     menuentry "Secure Boot" {
       chainloader /EFI/boot/uki.efi
     }
+    menuentry "Secure Boot nomodeset" {
+      chainloader /EFI/boot/nomodeset.efi
+      chainloader /EFI/boot/uki.efi
+    }
     ${buildMenuGrub2}
     submenu "HiDPI, Quirks and Accessibility" --class hidpi --class submenu {
       ${grubMenuCfg}
