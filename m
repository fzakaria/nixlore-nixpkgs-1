From: "Arian van Putten" <arian.vanputten@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/image/amazon: introduce
Date: Sun, 06 Oct 2024 20:26:31 +0000
Message-ID: <346940.patch.6c9a6b20b493@nixpkgs.nixlore.dev>
In-Reply-To: <346940@nixpkgs.nixlore.dev>
References: <346940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346940/commits/6c9a6b20b493d300dd31f3eb22afe214f7f0d0f2
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uses repart to build a hybrid GPT/BIOS image

This uses `runInLinuxVM` to install the bootloader.
We can probably get away with skipping `runInLinuxVM` on UEFI
by using `systemd-boot` instead -- but this is a start
---
 nixos/modules/image/amazon.nix | 121 +++++++++++++++++++++++++++++++++
 nixos/modules/image/images.nix |   2 +-
 nixos/release.nix              |   2 +-
 nixos/tests/amazon-image.nix   |  60 ++++++++++++++++
 4 files changed, 183 insertions(+), 2 deletions(-)
 create mode 100644 nixos/modules/image/amazon.nix
 create mode 100644 nixos/tests/amazon-image.nix

diff --git a/nixos/modules/image/amazon.nix b/nixos/modules/image/amazon.nix
new file mode 100644
index 000000000000..ce6e4026cb1d
--- /dev/null
+++ b/nixos/modules/image/amazon.nix
@@ -0,0 +1,121 @@
+{
+  pkgs,
+  config,
+  lib,
+  ...
+}:
+let
+  cfg = config.image.amazon;
+in
+{
+  imports = [ ./repart.nix ];
+  options = {
+    image.amazon = {
+      bootMode = lib.mkOption {
+        type = lib.types.enum [
+          "uefi-preferred"
+          "uefi"
+        ];
+        default = if pkgs.hostPlatform.isAarch64 then "uefi" else "uefi-preferred";
+      };
+    };
+
+  };
+  config = {
+    boot.loader.grub = {
+      enable = true;
+      efiSupport = true;
+      efiInstallAsRemovable = true;
+      device = if cfg.bootMode == "uefi-preferred" then "/dev/vda" else "nodev";
+    };
+    fileSystems."/" = {
+      fsType = "ext4";
+      device = "/dev/disk/by-partlabel/root";
+    };
+    # Grows on first boot
+    systemd.repart.partitions = {
+      "10-root".repartConfig.Type = "root";
+    };
+    systemd.services.nix-store-load-db = {
+      wantedBy = [ "multi-user.target" ];
+      before = [ "nix-daemon.socket" ];
+      unitConfig.ConditionFirstBoot = true;
+      serviceConfig.ExecStart = "nix-store --load-db < /nix/store/.registration";
+    };
+    system.image.id = config.system.name;
+    system.image.version = config.system.nixos.version;
+    image.repart = {
+      name = config.system.name;
+      partitions = {
+        "00-esp" = {
+          repartConfig = {
+            Type = "esp";
+            Format = "vfat";
+            SizeMinBytes = "1G";
+            SizeMaxBytes = "1G";
+          };
+        };
+        "05-bios" = lib.mkIf (config.image.amazon.bootMode == "uefi-preferred") {
+          repartConfig = {
+            Type = "21686148-6449-6e6f-744e-656564454649";
+            SizeMinBytes = "1M";
+            SizeMaxBytes = "1M";
+          };
+        };
+        "10-root" = {
+          storePaths = [ config.system.build.toplevel ];
+          contents = {
+            # This is needed for nixos-enter to work
+            "/etc/NIXOS".source = pkgs.writeText "NIXOS" "";
+            "/nix/var/nix/profiles".source = pkgs.runCommand "profiles" { } ''
+              mkdir -p $out
+              ln -s ${config.system.build.toplevel} $out/system-1-link
+              ln -s /nix/var/nix/profiles/system-1-link $out/system
+            '';
+          };
+          repartConfig = {
+            Type = "root";
+            Label = "root";
+            Format = config.fileSystems."/".fsType;
+            Minimize = "guess";
+          };
+        };
+      };
+    };
+
+    system.build.amazonImage = pkgs.vmTools.runInLinuxVM (
+      pkgs.runCommand config.system.build.image.name
+        {
+          preVM = ''
+            cp ${config.system.build.image}/${config.image.repart.imageFile} ${config.image.repart.imageFile}
+            chmod u+w ${config.image.repart.imageFile}
+            diskImage=${config.image.repart.imageFile}
+          '';
+          postVM = ''
+            mkdir -p $out
+            cp $diskImage $out/${config.image.repart.imageFile}
+          '';
+          buildInputs = with pkgs; [
+            nixos-enter
+            util-linux
+          ];
+        }
+        ''
+          rootDisk=/dev/vda3
+          mkdir /dev/block
+          ln -s /dev/vda1 /dev/block/254:1
+          mountPoint=/mnt
+          mkdir $mountPoint
+          mount $rootDisk $mountPoint
+          mkdir -p $mountPoint/boot
+          mount /dev/vda1 $mountPoint/boot
+
+          export HOME=$TMPDIR
+          ls -la $mountPoint/nix/var/nix/profiles
+
+          NIXOS_INSTALL_BOOTLOADER=1 nixos-enter --root $mountPoint -- ${config.system.build.toplevel}/bin/switch-to-configuration boot
+        ''
+    );
+  };
+
+}
diff --git a/nixos/modules/image/images.nix b/nixos/modules/image/images.nix
index f3cdde327d36..fdb283a183ba 100644
--- a/nixos/modules/image/images.nix
+++ b/nixos/modules/image/images.nix
@@ -9,7 +9,7 @@ let
   inherit (lib) types;
 
   imageModules = {
-    amazon = ../../maintainers/scripts/ec2/amazon-image.nix;
+    amazon = ./amazon.nix;
     azure = ../virtualisation/azure-image.nix;
     digital-ocean = ../virtualisation/digital-ocean-image.nix;
     google-compute = ../virtualisation/google-compute-image.nix;
diff --git a/nixos/release.nix b/nixos/release.nix
index 316b66d9bd4e..b5852cb6ae12 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -315,7 +315,7 @@ rec {
         modules = [
           configuration
           versionModule
-          ./maintainers/scripts/ec2/amazon-image.nix
+          ({modulesPath,...}: { imports = [ "${modulesPath}/image/amazon.nix" ]; })
         ];
       }).config.system.build.amazonImage
     )
diff --git a/nixos/tests/amazon-image.nix b/nixos/tests/amazon-image.nix
new file mode 100644
index 000000000000..c2aaa59d680a
--- /dev/null
+++ b/nixos/tests/amazon-image.nix
@@ -0,0 +1,60 @@
+# Tests building and running a GUID Partition Table (GPT) appliance image.
+# "Appliance" here means that the image does not contain the normal NixOS
+# infrastructure of a system profile and cannot be re-built via
+# `nixos-rebuild`.
+
+{ lib, ... }:
+
+let rootPartitionLabel = "root";
+in {
+  name = "appliance-gpt-image";
+
+  meta.maintainers = with lib.maintainers; [ arianvp ];
+
+  defaults = { lib, ... }: {
+    imports = [ ../modules/image/amazon.nix ];
+
+    virtualisation.directBoot.enable = false;
+    virtualisation.mountHostNixStore = false;
+    virtualisation.installBootLoader = true;
+
+    virtualisation.fileSystems = lib.mkForce {
+      "/" = {
+        device = "/dev/disk/by-partlabel/root";
+        fsType = "ext4";
+      };
+    };
+
+    image.repart = {
+      # OVMF does not work with the default repart sector size of 4096
+      sectorSize = 512;
+    };
+  };
+
+  nodes.uefi = { virtualisation.useEFIBoot = true; };
+  nodes.bios = { virtualisation.useEFIBoot = false; };
+
+  testScript = { nodes, ... }: ''
+    import os
+    import subprocess
+    import tempfile
+
+    tmp_disk_image = tempfile.NamedTemporaryFile()
+
+    subprocess.run([
+      "${nodes.uefi.virtualisation.qemu.package}/bin/qemu-img",
+      "create",
+      "-f",
+      "qcow2",
+      "-b",
+      "${nodes.uefi.system.build.finalImage}/${nodes.uefi.image.repart.imageFile}",
+      "-F",
+      "raw",
+      tmp_disk_image.name,
+    ])
+
+    # Set NIX_DISK_IMAGE so that the qemu script finds the right disk image.
+    os.environ['NIX_DISK_IMAGE'] = tmp_disk_image.name
+    uefi.wait_for_unit("default.target")
+  '';
+}
