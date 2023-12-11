From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/41] iso-image: Move secure boot functionality out into a separate module
Date: Mon, 11 Dec 2023 15:09:45 +0000
Message-ID: <273567.patch.e6ec4c426639@nixpkgs.nixlore.dev>
In-Reply-To: <273567@nixpkgs.nixlore.dev>
References: <273567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273567/commits/e6ec4c426639eee2b22f2927ea17c8aa29ac558b
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../installer/cd-dvd/iso-image-secureboot.nix | 318 ++++++++++++++++++
 nixos/modules/installer/cd-dvd/iso-image.nix  | 180 ++--------
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/security/secureboot.nix         | 103 ++++++
 4 files changed, 441 insertions(+), 161 deletions(-)
 create mode 100644 nixos/modules/installer/cd-dvd/iso-image-secureboot.nix
 create mode 100644 nixos/modules/security/secureboot.nix

diff --git a/nixos/modules/installer/cd-dvd/iso-image-secureboot.nix b/nixos/modules/installer/cd-dvd/iso-image-secureboot.nix
new file mode 100644
index 000000000000..21fbc5189c7c
--- /dev/null
+++ b/nixos/modules/installer/cd-dvd/iso-image-secureboot.nix
@@ -0,0 +1,318 @@
+# This module creates a bootable ISO image containing the given NixOS
+# configuration.  The derivation for the ISO image will be placed in
+# config.system.build.isoImage.
+
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  sysroot = "/sysroot";
+
+  targetArch =
+    if config.boot.loader.grub.forcei686 then
+      "ia32"
+    else
+      pkgs.stdenv.hostPlatform.efiArch;
+
+  uki = pkgs.runCommand "uki" { } ''
+    mkdir $out
+    hash=$(sha256sum ${config.system.build.squashfsStore} | cut -d ' ' -f 1)
+    args=(
+      build
+      --output $out/uki.efi
+      --linux ${config.boot.kernelPackages.kernel + "/" + config.system.boot.loader.kernelFile}
+      --initrd ${config.system.build.initialRamdisk + "/" + config.system.boot.loader.initrdFile}
+      --cmdline init=${config.system.build.toplevel}/init\ ${escapeShellArg (toString config.boot.kernelParams)}\ store_squashfs_hash=$hash
+      --os-release ${config.system.build.etc}/os-release
+      --stub ${pkgs.systemd}/lib/systemd/boot/efi/linux${targetArch}.efi.stub
+      --sbat ${config.boot.secureboot.sbat}
+    )
+    ${pkgs.buildPackages.ukify}/lib/systemd/ukify "''${args[@]}"
+  '';
+
+  grubConfig = pkgs.writeTextFile {
+    name = "grub.cfg";
+    checkPhase = ''
+      ${pkgs.buildPackages.grub2_efi}/bin/grub-script-check $target
+    '';
+    text = ''
+      set timeout=${toString config.boot.loader.timeout}
+
+      clear
+      echo ""
+      echo "Loading graphical boot menu..."
+      echo ""
+      echo "Press 't' to use the text boot menu on this console..."
+      echo ""
+
+      insmod gfxterm
+      set gfxpayload=keep
+
+      menuentry 'NixOS installer' {
+        chainloader /EFI/boot/uki.efi
+      }
+      menuentry 'Firmware Setup' --class settings {
+        fwsetup
+        clear
+        echo ""
+        echo "If you see this message, your EFI system doesn't support this feature."
+        echo ""
+      }
+      menuentry 'Next EFI boot entry' {
+        exit
+      }
+      menuentry 'Shutdown' --class shutdown {
+        halt
+      }
+    '';
+  };
+
+  grubImage = pkgs.runCommand "grub.img"
+    {
+      nativeBuildInputs = [ pkgs.buildPackages.grub2_efi ];
+      strictDeps = true;
+      __structuredAttrs = true;
+      modules = [
+        "fat"
+        "iso9660"
+        "part_gpt"
+        "part_msdos"
+
+        "normal"
+        "boot"
+        "configfile"
+        "loopback"
+        "chain"
+        "halt"
+
+        "efifwsetup"
+
+        "minicmd"
+
+        "efi_gop"
+
+        "ls"
+        "cat"
+
+        "search"
+        "search_label"
+        "search_fs_uuid"
+        "search_fs_file"
+        "echo"
+
+        "serial"
+
+        "gfxmenu"
+        "gfxterm"
+        "gfxterm_background"
+        "gfxterm_menu"
+        "test"
+        "loadenv"
+        "all_video"
+        "videoinfo"
+
+        "png"
+
+        "efi_uga"
+      ];
+    } ''
+    mkdir -p $out
+    grub-mkimage \
+      --sbat=${config.boot.secureboot.sbat} \
+      --directory=${pkgs.grub2_efi}/lib/grub/${pkgs.grub2_efi.grubTarget} \
+      -o $out/grub.efi \
+      -p /EFI/boot \
+      -O ${pkgs.grub2_efi.grubTarget} \
+      ''${modules[@]}
+  '';
+
+  efiDir = (pkgs.linkFarm "efi-dir" {
+    "EFI/boot/boot${targetArch}.efi" = config.boot.secureboot.shim;
+    "EFI/boot/grub${targetArch}.efi" = config.boot.secureboot.signFile (grubImage + "/grub.efi");
+    "EFI/boot/uki.efi" = config.boot.secureboot.signFile (uki + "/uki.efi");
+    "EFI/nixos-installer-image" = builtins.toFile "marker" "";
+    "EFI/boot/grub.cfg" = grubConfig;
+  }).overrideAttrs (o: {
+    buildCommand = o.buildCommand + ''
+      cd -
+      mv $out tmp
+      cp -r --dereference tmp $out
+    '';
+  });
+
+  efiImage = pkgs.runCommand "efi-image_eltorito"
+    {
+      nativeBuildInputs = [ pkgs.buildPackages.mtools pkgs.buildPackages.libfaketime pkgs.buildPackages.dosfstools ];
+      strictDeps = true;
+    }
+    # Be careful about determinism: du --apparent-size,
+    #   dates (cp -p, touch, mcopy -m, faketime for label), IDs (mkfs.vfat -i)
+    ''
+      mkdir contents && cd contents
+      cp -rp --dereference "${efiDir}/EFI" ./EFI
+      find . -exec touch --date=2000-01-01 {} +
+
+      # Round up to the nearest multiple of 1MB, for more deterministic du output
+      usage_size=$(( $(du -s --block-size=1M --apparent-size . | tr -cd '[:digit:]') * 1024 * 1024 ))
+      # Make the image 110% as big as the files need to make up for FAT overhead
+      image_size=$(( ($usage_size * 110) / 100 ))
+      # Make the image fit blocks of 1M
+      block_size=$((1024*1024))
+      image_size=$(( ($image_size / $block_size + 1) * $block_size ))
+      echo "Usage size: $usage_size"
+      echo "Image size: $image_size"
+      truncate --size=$image_size "$out"
+      mkfs.vfat --invariant -i 12345678 -n EFIBOOT "$out"
+
+      # Force a fixed order in mcopy for better determinism, and avoid file globbing
+      for d in $(find EFI -type d | sort); do
+        faketime "2000-01-01 00:00:00" mmd -i "$out" "::/$d"
+      done
+
+      for f in $(find EFI -type f | sort); do
+        mcopy -pvm -i "$out" "$f" "::/$f"
+      done
+
+      # Verify the FAT partition.
+      fsck.vfat -vn "$out"
+    '';
+
+in
+
+{
+  config = {
+
+    boot.initrd.systemd.enable = true;
+
+    boot.initrd.systemd.mounts = [
+      {
+        where = "/sysroot";
+        what = "tmpfs";
+        mountConfig = {
+          Type = "tmpfs";
+          Options = [ "mode=0755" ];
+        };
+      }
+    ];
+    boot.initrd.systemd.services.verify-squashfs = {
+      requiredBy = [ "sysroot-nix-.ro\\x2dstore.mount" ];
+      before = [ "sysroot-nix-.ro\\x2dstore.mount" ];
+      requires = [ "sysroot-iso.mount" ];
+      after = [ "sysroot-iso.mount" ];
+      unitConfig.DefaultDependencies = false;
+      serviceConfig = {
+        Type = "oneshot";
+        StandardOutput = "kmsg+console";
+        RemainAfterExit = true;
+      };
+      script = ''
+        set -x
+        </proc/cmdline readarray -d ' ' params
+        for param in "''${params[@]}"; do
+          [[ $param = store_squashfs_hash=* ]] || continue
+          hash="''${param#store_squashfs_hash=}"
+          hash="''${hash%$'\n'}"
+        done
+        if [[ -z "$hash" ]]; then
+          echo "Could not find expected Nix store squashfs hash on command line."
+          false
+        fi
+        sha256sum -c <<EOF
+        $hash ${config.fileSystems."/nix/.ro-store".device}
+        EOF
+      '';
+    };
+    # overlayfs requires the mutable directories, but
+    # won't create them by itself.
+    boot.initrd.systemd.services.mkdir-rw-store = {
+      description = "Store Overlay Mutable Directories";
+      wantedBy = [ "sysroot-nix-store.mount" ];
+      before = [ "sysroot-nix-store.mount" ];
+      unitConfig.RequiresMountsFor = "/sysroot/nix/.rw-store";
+      serviceConfig = {
+        Type = "oneshot";
+        RemainAfterExit = true;
+      };
+      script = ''
+        mkdir -p /sysroot/nix/.rw-store/{work,store}
+      '';
+    };
+
+    boot.loader.grub.enable = false;
+
+    fileSystems = {
+      "/" = mkImageMediaOverride
+        {
+          fsType = "tmpfs";
+          options = [ "mode=0755" ];
+        };
+
+      "/iso" = mkImageMediaOverride
+        {
+          label = config.isoImage.volumeID;
+          fsType = "auto";
+          neededForBoot = true;
+          noCheck = true;
+        };
+
+      # In stage 1, mount a tmpfs on top of /nix/store (the squashfs
+      # image) to make this a live CD.
+      "/nix/.ro-store" = mkImageMediaOverride
+        {
+          fsType = "squashfs";
+          device = "${sysroot}/iso/nix-store.squashfs";
+          options = [ "loop" ];
+          neededForBoot = true;
+        };
+
+      "/nix/.rw-store" = mkImageMediaOverride
+        {
+          fsType = "tmpfs";
+          options = [ "mode=0755" ];
+          neededForBoot = true;
+        };
+
+      "/nix/store" = mkImageMediaOverride
+        {
+          fsType = "overlay";
+          device = "overlay";
+          options = [
+            "lowerdir=${sysroot}/nix/.ro-store"
+            "upperdir=${sysroot}/nix/.rw-store/store"
+            "workdir=${sysroot}/nix/.rw-store/work"
+          ];
+          depends = [
+            "${sysroot}/nix/.ro-store"
+            "${sysroot}/nix/.rw-store/store"
+            "${sysroot}/nix/.rw-store/work"
+          ];
+        };
+    };
+
+    isoImage.efiBootImage = config.boot.secureboot.signFile config.boot.secureboot.shim;
+    isoImage = {
+      includeRefind = false;
+      makeBiosBootable = false;
+      makeEfiBootable = true;
+      makeUsbBootable = true;
+    };
+
+    system.build.isoImage = lib.mkForce (pkgs.callPackage ../../../lib/make-iso9660-image.nix {
+      inherit (config.isoImage) isoName compressImage volumeID;
+      contents = [
+        { source = efiImage;
+          target = "/boot/efi.img";
+        }
+        { source = config.system.build.squashfsStore;
+          target = "/nix-store.squashfs";
+        }
+        { source = efiDir + "/EFI";
+          target = "/EFI";
+        }
+      ];
+      efiBootable = true;
+      efiBootImage = "boot/efi.img";
+    });
+  };
+}
diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
index f96648a06aa9..3ca6bf0adcbb 100644
--- a/nixos/modules/installer/cd-dvd/iso-image.nix
+++ b/nixos/modules/installer/cd-dvd/iso-image.nix
@@ -4,10 +4,8 @@
 
 { config, lib, pkgs, ... }:
 
-with lib;
-
 let
-  sysroot = "/sysroot";
+  inherit (lib) optionalString concatStringsSep optional boolToString types mkOption mkImageMediaOverride optionals stringLength optionalAttrs mkEnableOption literalExpression;
   /**
    * Given a list of `options`, concats the result of mapping each options
    * to a menuentry for use in grub.
@@ -38,28 +36,6 @@ let
     )
   ;
 
-  signFile = file: let
-    name = baseNameOf file;
-    signDrv = pkgs.runCommand "${name}-signed" { nativeBuildInputs = [ pkgs.buildPackages.sbsigntool ]; } ''
-      mkdir -p $out
-      sbsign \
-        --cert ${config.secureboot.signingCertificate} \
-        --output $out/${name} \
-        ${optionalString (config.secureboot.privateKeyFile != null) "--key ${config.secureboot.privateKeyFile}"} \
-        ${file}
-    '';
-    # TODO: validate that the signed thing is the same as the original
-    verifyDrv = pkgs.runCommand "${name}-signed-verified" {
-      nativeBuildInputs = [ pkgs.buildPackages.sbsigntool ];
-      passthru.unsigned = file;
-    } ''
-      sbverify --cert ${config.secureboot.signingCertificate} ${signDrv}/${name}
-      mkdir -p $out
-      cp -L ${signDrv}/${name} $out/
-    '';
-  in "${verifyDrv}/${name}";
-  maybeSignFile = file: if config.secureboot.signingCertificate == null then file else signFile file;
-
   /**
    * Builds the default options.
    */
@@ -192,23 +168,6 @@ let
       "# No refind for ${targetArch}"
   ;
 
-  uki = pkgs.runCommand "uki" {} ''
-    mkdir $out
-    hash=$(sha256sum ${config.system.build.squashfsStore} | cut -d ' ' -f 1)
-    args=(
-      build
-      --output $out/uki.efi
-      --linux ${config.boot.kernelPackages.kernel + "/" + config.system.boot.loader.kernelFile}
-      --initrd ${config.system.build.initialRamdisk + "/" + config.system.boot.loader.initrdFile}
-      --cmdline init=${config.system.build.toplevel}/init\ ${escapeShellArg (toString config.boot.kernelParams)}\ store_squashfs_hash=$hash
-      --os-release ${config.system.build.etc}/os-release
-      --stub ${pkgs.systemd}/lib/systemd/boot/efi/linuxx64.efi.stub
-      --sbat ${config.secureboot.sbat}
-    )
-    ${pkgs.buildPackages.ukify}/lib/systemd/ukify "''${args[@]}"
-  '';
-
-
   grubPkgs = if config.boot.loader.grub.forcei686 then pkgs.pkgsi686Linux else pkgs;
 
   grubMenuCfg = ''
@@ -347,7 +306,7 @@ let
     # Make our own efi program, we can't rely on "grub-install" since it seems to
     # probe for devices, even with --skip-fs-probe.
     grub-mkimage \
-      --sbat=${config.secureboot.sbat} \
+      ${optionalString (config.boot.secureboot.sbat != null) "--sbat=${config.boot.secureboot.sbat}"} \
       --directory=${grubPkgs.grub2_efi}/lib/grub/${grubPkgs.grub2_efi.grubTarget} \
       -o $out/grub.efi \
       -p /EFI/boot \
@@ -368,19 +327,10 @@ let
     # Add a marker so GRUB can find the filesystem.
     touch $out/EFI/nixos-installer-image
 
-
-    bootefi_path=$out/EFI/boot/boot${targetArch}.efi
-
     cp ${grubPkgs.grub2_efi}/share/grub/unicode.pf2 $out/EFI/boot/
 
-    ${if (config.secureboot.signingCertificate == null) then ''
-      cp ${grubImage}/grub.efi $out/EFI/boot/boot${targetArch}.efi
-    '' else ''
-      cp ${signFile "${grubImage}/grub.efi"} $out/EFI/boot/grub${targetArch}.efi
-      cp ${config.secureboot.shim} $bootefi_path
-    ''}
-
-    cp ${maybeSignFile "${uki}/uki.efi"} $out/EFI/boot/uki.efi
+    cp ${config.isoImage.efiBootImage} $out/EFI/boot/boot${targetArch}.efi
+    cp ${config.boot.secureboot.signFile "${grubImage}/grub.efi"} $out/EFI/boot/grub${targetArch}.efi
 
     cat <<EOF > $out/EFI/boot/grub.cfg
 
@@ -419,10 +369,6 @@ let
     # Menu entries
     #
 
-    # TODO: get rid of this and make all the entries use the UKI with optional aux binaries for commandline extensions
-    menuentry "Secure Boot" {
-      chainloader /EFI/boot/uki.efi
-    }
     ${buildMenuGrub2}
     submenu "HiDPI, Quirks and Accessibility" --class hidpi --class submenu {
       ${grubMenuCfg}
@@ -777,46 +723,14 @@ in
       '';
     };
 
-    secureboot.signingCertificate = mkOption {
-      default = null;
-      type = types.nullOr types.pathInStore;
-      description = lib.mdDoc ''
-        Certificate file to use for signing EFI binaries for Secure Boot.
-
-        For official NixOS installer images, this will be the NixOS
-        vendor certificate.
-
-        This should usually correspond to a Machine Owner Key (MOK)
-        enrolled on the machine being booted.
-      '';
-    };
-
-    secureboot.privateKeyFile = mkOption {
-      default = null;
-      type = types.nullOr types.pathInStore;
-      description = lib.mdDoc ''
-        Private key file to use for signing EFI binaries for Secure Boot.
-
-        This is insecure (leaks the private key to the world-readable
-        Nix store) and should only be used for testing!
-      '';
-    };
-
-    secureboot.shim = mkOption {
-      type = types.pathInStore;
-      description = ''
-        Path to a signed shim binary.
-
-        For most use cases, this should be the one signed with the
-        official NixOS keys, which will allow booting on systems with
-        Secure Boot enabled and only Microsoft keys trusted.
-      '';
-    };
-
-    secureboot.sbat = mkOption {
+    isoImage.efiBootImage = mkOption {
       type = types.pathInStore;
-      description = ''
-        Path to an SBAT CSV file which will be embedded in the signed GRUB binary.
+      internal = true;
+      default = "${grubImage}/grub.efi";
+      description = lib.mdDoc ''
+        The EFI image to boot.
+        The default is the GRUB image bundled with the config, but this may be overridden.
+        This is used to enable Secure Boot via shim.
       '';
     };
 
@@ -842,7 +756,7 @@ in
     # image) to make this a live CD.
     "/nix/.ro-store" = mkImageMediaOverride
       { fsType = "squashfs";
-        device = "${sysroot}/iso/nix-store.squashfs";
+        device = "/iso/nix-store.squashfs";
         options = [ "loop" ];
         neededForBoot = true;
       };
@@ -857,14 +771,14 @@ in
       { fsType = "overlay";
         device = "overlay";
         options = [
-          "lowerdir=${sysroot}/nix/.ro-store"
-          "upperdir=${sysroot}/nix/.rw-store/store"
-          "workdir=${sysroot}/nix/.rw-store/work"
+          "lowerdir=/nix/.ro-store"
+          "upperdir=/nix/.rw-store/store"
+          "workdir=/nix/.rw-store/work"
         ];
         depends = [
-          "${sysroot}/nix/.ro-store"
-          "${sysroot}/nix/.rw-store/store"
-          "${sysroot}/nix/.rw-store/work"
+          "/nix/.ro-store"
+          "/nix/.rw-store/store"
+          "/nix/.rw-store/work"
         ];
       };
   };
@@ -935,7 +849,7 @@ in
     # store on the CD.
     isoImage.contents =
       [
-        { source = maybeSignFile (config.boot.kernelPackages.kernel + "/" + config.system.boot.loader.kernelFile);
+        { source = config.boot.kernelPackages.kernel + "/" + config.system.boot.loader.kernelFile;
           target = "/boot/" + config.system.boot.loader.kernelFile;
         }
         { source = config.system.build.initialRamdisk + "/" + config.system.boot.loader.initrdFile;
@@ -1002,62 +916,6 @@ in
       efiBootImage = "boot/efi.img";
     });
 
-    boot.initrd.systemd.enable = true;
-
-    boot.initrd.systemd.mounts = [
-      {
-        where = "/sysroot";
-        what = "tmpfs";
-        mountConfig = {
-          Type = "tmpfs";
-          Options = ["mode=0755"];
-        };
-      }
-    ];
-    boot.initrd.systemd.services.verify-squashfs = {
-      requiredBy = ["sysroot-nix-.ro\\x2dstore.mount"];
-      before = ["sysroot-nix-.ro\\x2dstore.mount"];
-      requires = ["sysroot-iso.mount"];
-      after = ["sysroot-iso.mount"];
-      unitConfig.DefaultDependencies = false;
-      serviceConfig = {
-        Type = "oneshot";
-        StandardOutput = "kmsg+console";
-        RemainAfterExit = true;
-      };
-      script = ''
-        set -x
-        </proc/cmdline readarray -d ' ' params
-        for param in "''${params[@]}"; do
-          [[ $param = store_squashfs_hash=* ]] || continue
-          hash="''${param#store_squashfs_hash=}"
-          hash="''${hash%$'\n'}"
-        done
-        if [[ -z "$hash" ]]; then
-          echo "Could not find expected Nix store squashfs hash on command line."
-          false
-        fi
-        sha256sum -c <<EOF
-        $hash ${config.fileSystems."/nix/.ro-store".device}
-        EOF
-      '';
-    };
-    # overlayfs requires the mutable directories, but
-    # won't create them by itself.
-    boot.initrd.systemd.services.mkdir-rw-store = {
-      description = "Store Overlay Mutable Directories";
-      wantedBy = [ "sysroot-nix-store.mount" ];
-      before = [ "sysroot-nix-store.mount" ];
-      unitConfig.RequiresMountsFor = "/sysroot/nix/.rw-store";
-      serviceConfig = {
-        Type = "oneshot";
-        RemainAfterExit = true;
-      };
-      script = ''
-        mkdir -p /sysroot/nix/.rw-store/{work,store}
-      '';
-    };
-
     boot.postBootCommands =
       ''
         # After booting, register the contents of the Nix store on the
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 52c6fe5028f1..a6feb3b9daec 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -318,6 +318,7 @@
   ./security/polkit.nix
   ./security/rngd.nix
   ./security/rtkit.nix
+  ./security/secureboot.nix
   ./security/sudo.nix
   ./security/sudo-rs.nix
   ./security/systemd-confinement.nix
diff --git a/nixos/modules/security/secureboot.nix b/nixos/modules/security/secureboot.nix
new file mode 100644
index 000000000000..464e35a6ad29
--- /dev/null
+++ b/nixos/modules/security/secureboot.nix
@@ -0,0 +1,103 @@
+{ lib, config, pkgs, ... }:
+let
+  inherit (lib) types mkOption mkEnableOption optionalString;
+in {
+  options.boot.secureboot = {
+
+    enable = mkEnableOption "Secure Boot support";
+
+    signingCertificate = mkOption {
+      default = null;
+      type = types.nullOr types.pathInStore;
+      description = lib.mdDoc ''
+        Certificate file to use for verifying signed EFI binaries for
+        Secure Boot.
+
+        For official NixOS installer images, this will be the NixOS
+        vendor certificate.
+
+        Everywhere else, this should usually correspond to a Machine
+        Owner Key (MOK, for shim-based Secure Boot) or database
+        certificate (db, for Secure Boot without shim) enrolled on the
+        machine being booted.
+      '';
+    };
+
+    privateKeyFile = mkOption {
+      default = null;
+      type = types.nullOr types.pathInStore;
+      description = lib.mdDoc ''
+        Private key file to use for signing EFI binaries for Secure Boot.
+
+        This is insecure (leaks the private key to the world-readable
+        Nix store) and should only be used for testing!
+      '';
+    };
+
+    shim = mkOption {
+      type = types.pathInStore;
+      description = ''
+        Path to a signed shim binary.
+
+        For most use cases, this should be the one signed with the
+        official NixOS keys, which will allow booting on systems with
+        Secure Boot enabled and only Microsoft keys trusted.
+      '';
+    };
+
+    sbat = mkOption {
+      type = types.nullOr types.pathInStore;
+      default = null;
+      description = ''
+        Path to an SBAT CSV file which will be embedded in signed
+        binaries for Secure Boot.
+      '';
+    };
+
+    signingFunction = mkOption {
+      type = types.functionTo types.pathInStore;
+      description = ''
+        Function which, given a path, produces a derivation that signs
+        that path. Should return the path to the signed file in the
+        derivation output.
+      '';
+    };
+
+    signFile = mkOption {
+      type = types.functionTo types.pathInStore;
+      readOnly = true;
+      description = ''
+        Wraps signingFunction with a derivation that verifies the signature.
+      '';
+    };
+  };
+  config = {
+    boot.secureboot.signingFunction = lib.mkDefault (lib.warn "Using insecure secure boot signing function which leaks the private key to the store"
+      (file: let
+        name = baseNameOf file;
+        drv = pkgs.runCommand "${name}-signed" { nativeBuildInputs = [ pkgs.buildPackages.sbsigntool ]; } ''
+          mkdir -p $out
+          sbsign \
+            --cert ${config.boot.secureboot.signingCertificate} \
+            --output $out/${name} \
+            ${optionalString (config.boot.secureboot.privateKeyFile != null) "--key ${config.boot.secureboot.privateKeyFile}"} \
+            ${file}
+        '';
+      in "${drv}/${name}"
+      ));
+    boot.secureboot.signFile = file: let
+      name = baseNameOf file;
+      signedFile = config.boot.secureboot.signingFunction file;
+      # TODO: validate that the signed thing is the same as the original
+      verifyDrv = pkgs.runCommand "${name}-signed-verified" {
+        nativeBuildInputs = [ pkgs.buildPackages.sbsigntool ];
+        passthru.unsigned = file;
+      } ''
+        sbverify --cert ${config.boot.secureboot.signingCertificate} ${signedFile}
+        mkdir -p $out
+        cp -L ${signedFile} $out/
+      '';
+    in
+      if config.boot.secureboot.signingCertificate == null then file else "${verifyDrv}/${name}";
+  };
+}
