From: "nikstur" <nikstur@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/repart-image: init interactive
Date: Sun, 27 Oct 2024 16:35:59 +0000
Message-ID: <351699.patch.03024a95c049@nixpkgs.nixlore.dev>
In-Reply-To: <351699@nixpkgs.nixlore.dev>
References: <351699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351699/commits/03024a95c04960a9dcd31a0abb15b09d5b58ef1c
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/image/interactive.nix      | 95 ++++++++++++++++++++++++
 nixos/tests/all-tests.nix                |  1 +
 nixos/tests/interactive-repart-image.nix | 90 ++++++++++++++++++++++
 3 files changed, 186 insertions(+)
 create mode 100644 nixos/modules/image/interactive.nix
 create mode 100644 nixos/tests/interactive-repart-image.nix

diff --git a/nixos/modules/image/interactive.nix b/nixos/modules/image/interactive.nix
new file mode 100644
index 000000000000..f7d5f08f717e
--- /dev/null
+++ b/nixos/modules/image/interactive.nix
@@ -0,0 +1,95 @@
+# An interactive image built using systemd-repart.
+#
+# This is a higher-level abstraction built on top of repart.nix but designed
+# to give you an interactive (i.e. with Nix available and working image.) image.
+#
+# You can use this by importing this module in your config.
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  rootPartitionLabel = "root";
+
+  closureInfo = pkgs.closureInfo {
+    rootPaths = [ config.system.build.toplevel ];
+  };
+
+  # Build the nix state at /nix/var/nix for the image
+  #
+  # This does two things:
+  # (1) Setup the initial profile
+  # (2) Create an initial Nix DB so that the nix tools work
+  nixState = pkgs.runCommand "nix-state" { nativeBuildInputs = [ pkgs.buildPackages.nix ]; } ''
+    mkdir -p $out/profiles
+    ln -s ${config.system.build.toplevel} $out/profiles/system-1-link
+    ln -s /nix/var/nix/profiles/system-1-link $out/profiles/system
+
+    export NIX_STATE_DIR=$out
+    nix-store --load-db < ${closureInfo}/registration
+  '';
+in
+{
+
+  imports = [ ./repart.nix ];
+
+  assertions = [
+    {
+      assertion = !config.boot.loader.grub.enable;
+      message = "You cannot use an interactive repart image with grub.";
+    }
+  ];
+
+  fileSystems = {
+    "/" = {
+      device = "/dev/disk/by-partlabel/${rootPartitionLabel}";
+      fsType = "ext4";
+    };
+  };
+  # By not providing an entry in fileSystems for the ESP, systemd will
+  # automount it to `/efi`.
+  boot.loader.efi.efiSysMountPoint = "/efi";
+
+  system.image = {
+    id = config.system.name;
+    version = config.system.nixos.version;
+  };
+
+  image.repart = {
+    name = config.system.name;
+    partitions = {
+      "esp" = {
+        # Populate the ESP statically so that we can boot this image.
+        contents =
+          let
+            efiArch = config.nixpkgs.hostPlatform.efiArch;
+          in
+          {
+            "/EFI/BOOT/BOOT${lib.toUpper efiArch}.EFI".source = "${config.systemd.package}/lib/systemd/boot/efi/systemd-boot${efiArch}.efi";
+            "/EFI/systemd/systemd-bootx64.efi".source = "${config.systemd.package}/lib/systemd/boot/efi/systemd-boot${efiArch}.efi";
+            "/EFI/Linux/${config.system.boot.loader.ukiFile}".source = "${config.system.build.uki}/${config.system.boot.loader.ukiFile}";
+          };
+        repartConfig = {
+          Type = "esp";
+          Format = "vfat";
+          SizeMinBytes = if config.nixpkgs.hostPlatform.isx86_64 then "64M" else "96M";
+        };
+      };
+      "root" = {
+        storePaths = [ config.system.build.toplevel ];
+        contents = {
+          "/nix/var/nix".source = nixState;
+        };
+        repartConfig = {
+          Type = "root";
+          Format = config.fileSystems."/".fsType;
+          Label = rootPartitionLabel;
+          Minimize = "guess";
+        };
+      };
+    };
+  };
+
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index dd6519ff9361..e9f6c2f2c248 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -476,6 +476,7 @@ in {
   installer = handleTest ./installer.nix {};
   installer-systemd-stage-1 = handleTest ./installer-systemd-stage-1.nix {};
   intune = handleTest ./intune.nix {};
+  interactive-repart-image = runTest ./interactive-repart-image.nix;
   invoiceplane = handleTest ./invoiceplane.nix {};
   iodine = handleTest ./iodine.nix {};
   ipv6 = handleTest ./ipv6.nix {};
diff --git a/nixos/tests/interactive-repart-image.nix b/nixos/tests/interactive-repart-image.nix
new file mode 100644
index 000000000000..75767b5d256b
--- /dev/null
+++ b/nixos/tests/interactive-repart-image.nix
@@ -0,0 +1,90 @@
+# Tests building and running an interactive image with repart.
+
+{ lib, ... }:
+
+let
+  common = {
+    imports = [ ../modules/image/interactive.nix ];
+
+    # These options serve to make it properly boot from the provided image.
+    virtualisation = {
+      directBoot.enable = false;
+      mountHostNixStore = false;
+      useEFIBoot = true;
+      fileSystems = lib.mkForce {
+        "/" = {
+          device = "/dev/disk/by-partlabel/root";
+          fsType = "ext4";
+        };
+      };
+    };
+
+    boot.loader = {
+      systemd-boot.enable = true;
+      efi.canTouchEfiVariables = true;
+    };
+    system.switch.enable = true;
+
+  };
+in
+{
+  name = "interactive-repart-image";
+
+  meta.maintainers = with lib.maintainers; [ nikstur ];
+
+  nodes = {
+    machine =
+      { nodes, ... }:
+      {
+        imports = [ common ];
+        system.extraDependencies = [ nodes.new.system.build.toplevel ];
+      };
+
+    new = {
+      imports = [ common ];
+      system.name = "new";
+    };
+  };
+
+  testScript =
+    { nodes, ... }:
+    ''
+      import os
+      import subprocess
+      import tempfile
+
+      tmp_disk_image = tempfile.NamedTemporaryFile()
+
+      subprocess.run([
+        "${nodes.machine.virtualisation.qemu.package}/bin/qemu-img",
+        "create",
+        "-f",
+        "qcow2",
+        "-b",
+        "${nodes.machine.system.build.image}/${nodes.machine.image.repart.imageFile}",
+        "-F",
+        "raw",
+        tmp_disk_image.name,
+      ])
+
+      # Set NIX_DISK_IMAGE so that the qemu script finds the right disk image.
+      os.environ['NIX_DISK_IMAGE'] = tmp_disk_image.name
+
+      # Before switching (and thus creating new boot loader entries) this path shouldn't exist
+      machine.fail("stat /efi/EFI/nixos")
+
+      machine.succeed("nix-env -p /nix/var/nix/profiles/system --set ${nodes.new.system.build.toplevel}")
+      machine.succeed("${nodes.new.system.build.toplevel}/bin/switch-to-configuration boot")
+
+      # After switching there should be three files in here, an initrd and a
+      # kernel from the initial generation and a new initrd from the new
+      # generation.
+      files_on_esp = machine.succeed("ls -1 /efi/EFI/nixos/").strip()
+      number_of_files = len(files_on_esp.splitlines())
+
+      print(files_on_esp)
+      print(number_of_files)
+
+      assert number_of_files == 3
+    '';
+}
