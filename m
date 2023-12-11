From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/41] WIP: generate a UKI and boot that
Date: Mon, 11 Dec 2023 15:09:26 +0000
Message-ID: <273567.patch.21d15480f2a0@nixpkgs.nixlore.dev>
In-Reply-To: <273567@nixpkgs.nixlore.dev>
References: <273567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273567/commits/21d15480f2a0396ba3322a46c1895d8038e8d86a
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This boots fine with Secure Boot disabled, but somehow not with it
enabled -- even though the messages from shim suggest that it's
verifying just fine.

pe.c:571:generate_hash() sha1 authenticode hash:
pe.c:572:generate_hash() 00000000  XX XX XX XX XX XX XX XX  XX XX XX XX 4e b6 d2 d0  XXXXXXXXXXXX|N...|
pe.c:572:generate_hash() 00000004  51 62 f1 63 27 4a 1b 46  c3 9a 25 6d af 6f 7a 86  |Qb.c'J.F..%m.oz.|
pe.c:573:generate_hash() sha256 authenticode hash:
pe.c:574:generate_hash() 00000000  4c a1 77 bf 00 20 5d 60  45 aa 24 a1 33 db e1 d6  |L.w.. ]`E.$.3...|
pe.c:574:generate_hash() 00000010  f6 47 5f 3b da 29 80 cb  ac 60 73 fa 07 dd 8f e6  |.G_;.)...`s.....|
shim.c:736:verify_buffer_sbat() sbat section base:0x75E4B620 size:0x200
pe.c:868:verify_sbat_section() SBAT section data
pe.c:870:verify_sbat_section() sbat, 1, SBAT Version, sbat, 1, https://github.com/rhboot/shim/blob/main/SBAT.md
pe.c:870:verify_sbat_section() systemd, 1, The systemd Developers, systemd, 254, https://systemd.io/
pe.c:870:verify_sbat_section() systemd.nixos, 1, NixOS, systemd, 254.3, https://nixos.org/
sbat.c:125:verify_single_entry() component sbat has a matching SBAT variable entry, verifying
sbat.c:191:verify_sbat_helper() finished verifying SBAT data: Success
pe.c:571:generate_hash() sha1 authenticode hash:
pe.c:572:generate_hash() 00000000  XX XX XX XX XX XX XX XX  XX XX XX XX 4e b6 d2 d0  XXXXXXXXXXXX|N...|
pe.c:572:generate_hash() 00000004  51 62 f1 63 27 4a 1b 46  c3 9a 25 6d af 6f 7a 86  |Qb.c'J.F..%m.oz.|
pe.c:573:generate_hash() sha256 authenticode hash:
pe.c:574:generate_hash() 00000000  4c a1 77 bf 00 20 5d 60  45 aa 24 a1 33 db e1 d6  |L.w.. ]`E.$.3...|
pe.c:574:generate_hash() 00000010  f6 47 5f 3b da 29 80 cb  ac 60 73 fa 07 dd 8f e6  |.G_;.)...`s.....|
shim.c:611:verify_buffer_authenticode() check_allowlist: Not Found
shim.c:665:verify_buffer_authenticode() Attempting to verify signature 0:
shim.c:154:check_db_cert_in_ram() trying to verify cert 0 (dbx)
shim.c:154:check_db_cert_in_ram() trying to verify cert 0 (db)
shim.c:154:check_db_cert_in_ram() trying to verify cert 0 (MokListRT)
shim.c:164:check_db_cert_in_ram() AuthenticodeVerify() succeeded: 1
/EndEntire
file path: /ACPI(a0341d0,0)/PCI(1,1)/ATAPI(1,0,0)/File(\EFI\boot)/File(uki.efi)/EndEntire
error: cannot load image.
---
 nixos/modules/installer/cd-dvd/iso-image.nix | 28 +++++++++++++++-----
 nixos/modules/installer/cd-dvd/sbat.csv      |  2 ++
 2 files changed, 24 insertions(+), 6 deletions(-)
 create mode 100644 nixos/modules/installer/cd-dvd/sbat.csv

diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
index f269c01af95d..7027cf7542d6 100644
--- a/nixos/modules/installer/cd-dvd/iso-image.nix
+++ b/nixos/modules/installer/cd-dvd/iso-image.nix
@@ -190,6 +190,21 @@ let
       "# No refind for ${targetArch}"
   ;
 
+  uki = pkgs.runCommand "uki" {} ''
+    mkdir $out
+    args=(
+      build
+      --output $out/uki.efi
+      --linux ${config.boot.kernelPackages.kernel + "/" + config.system.boot.loader.kernelFile}
+      --initrd ${config.system.build.initialRamdisk + "/" + config.system.boot.loader.initrdFile}
+      --cmdline init=${config.system.build.toplevel}/init\ ${escapeShellArg (toString config.boot.kernelParams)}
+      --os-release ${config.system.build.etc}/os-release
+      --stub ${pkgs.systemd}/lib/systemd/boot/efi/linuxx64.efi.stub
+      --sbat ${./sbat.csv}
+    )
+    ${pkgs.buildPackages.ukify}/lib/systemd/ukify "''${args[@]}"
+  '';
+
   grubPkgs = if config.boot.loader.grub.forcei686 then pkgs.pkgsi686Linux else pkgs;
 
   grubMenuCfg = ''
@@ -324,16 +339,11 @@ let
       fi
     done
 
-    cat >>sbat.csv <<EOF
-    sbat,1,SBAT Version,sbat,1,https://github.com/rhboot/shim/blob/main/SBAT.md
-    shim,1,UEFI shim,shim,16,https://github.com/rhboot/shim
-    EOF
-
     mkdir -p $out
     # Make our own efi program, we can't rely on "grub-install" since it seems to
     # probe for devices, even with --skip-fs-probe.
     grub-mkimage \
-      --sbat=sbat.csv \
+      --sbat=${./sbat.csv} \
       --directory=${grubPkgs.grub2_efi}/lib/grub/${grubPkgs.grub2_efi.grubTarget} \
       -o $out/grub.efi \
       -p /EFI/boot \
@@ -366,6 +376,8 @@ let
       cp ${config.secureboot.shim} $bootefi_path
     ''}
 
+    cp ${maybeSignFile "${uki}/uki.efi"} $out/EFI/boot/uki.efi
+
     cat <<EOF > $out/EFI/boot/grub.cfg
 
     set textmode=${boolToString (config.isoImage.forceTextMode)}
@@ -403,6 +415,10 @@ let
     # Menu entries
     #
 
+    # TODO: get rid of this and make all the entries use the UKI with optional aux binaries for commandline extensions
+    menuentry "Secure Boot" {
+      chainloader /EFI/boot/uki.efi
+    }
     ${buildMenuGrub2}
     submenu "HiDPI, Quirks and Accessibility" --class hidpi --class submenu {
       ${grubMenuCfg}
diff --git a/nixos/modules/installer/cd-dvd/sbat.csv b/nixos/modules/installer/cd-dvd/sbat.csv
new file mode 100644
index 000000000000..8c50305c1435
--- /dev/null
+++ b/nixos/modules/installer/cd-dvd/sbat.csv
@@ -0,0 +1,2 @@
+sbat,1,SBAT Version,sbat,1,https://github.com/rhboot/shim/blob/main/SBAT.md
+shim,1,UEFI shim,shim,16,https://github.com/rhboot/shim
\ No newline at end of file
