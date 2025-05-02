From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixosTest.device-tree: init with systemd-boot and grub tests
Date: Fri, 02 May 2025 21:23:24 +0000
Message-ID: <403746.patch.4eb3f70a0798@nixpkgs.nixlore.dev>
In-Reply-To: <403746@nixpkgs.nixlore.dev>
References: <403746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403746/commits/4eb3f70a0798c34b983ef5168300c30b1af02293
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix   |   1 +
 nixos/tests/device-tree.nix | 118 ++++++++++++++++++++++++++++++++++++
 2 files changed, 119 insertions(+)
 create mode 100644 nixos/tests/device-tree.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 82d53c0613c6..c33cd661f85b 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -416,6 +416,7 @@ in
   deluge = runTest ./deluge.nix;
   dendrite = runTest ./matrix/dendrite.nix;
   dependency-track = runTest ./dependency-track.nix;
+  device-tree = import ./device-tree.nix { inherit pkgs runTestOn; };
   devpi-server = runTest ./devpi-server.nix;
   dex-oidc = runTest ./dex-oidc.nix;
   dhparams = runTest ./dhparams.nix;
diff --git a/nixos/tests/device-tree.nix b/nixos/tests/device-tree.nix
new file mode 100644
index 000000000000..cc4f6b0839d9
--- /dev/null
+++ b/nixos/tests/device-tree.nix
@@ -0,0 +1,118 @@
+{
+  pkgs,
+  runTestOn,
+}:
+
+let
+  inherit (pkgs) lib;
+  common = {
+    virtualisation.useBootLoader = true;
+    virtualisation.useEFIBoot = true;
+
+    hardware.deviceTree = {
+      dtbFile = lib.mkOverride 1490 (
+        pkgs.runCommand "qemu-aarch64-virt.dtb" { } ''
+          ${pkgs.qemu}/bin/qemu-system-aarch64 -cpu max -machine virt,gic-version=max,accel=kvm:tcg,dumpdtb=$out
+        ''
+      );
+
+      overlays = [
+        {
+          name = "model";
+          dtsText = ''
+            /dts-v1/;
+            /plugin/;
+
+            / {
+                compatible = "linux,dummy-virt";
+
+                fragment@0 {
+                    target-path = "/";
+                    __overlay__ {
+                        model = "test model";
+                    };
+                };
+            };
+          '';
+        }
+      ];
+    };
+
+    specialisation.something.configuration = {
+      hardware.deviceTree.platform = "rockchip";
+      hardware.deviceTree.dtsText = ''
+        /dts-v1/;
+
+        #include "rk3588.dtsi"
+
+        / {
+          model = "Test Model";
+          compatible = "rockchip,rk3588";
+        };
+
+        &sdhci {
+          status = "okay";
+        };
+      '';
+    };
+  };
+in
+
+{
+  systemd-boot = runTestOn [ "aarch64-linux" ] {
+    name = "systemd-boot-devicetree";
+    meta.maintainers = with lib.maintainers; [
+      qbisi
+    ];
+
+    nodes.machine =
+      { pkgs, lib, ... }:
+      {
+        imports = [ common ];
+
+        boot.loader.systemd-boot.enable = true;
+      };
+
+    testScript =
+      { nodes, ... }:
+      ''
+        machine.start()
+        machine.wait_for_unit("multi-user.target")
+
+        machine.succeed("grep 'test model' /sys/firmware/devicetree/base/model")
+
+        machine.succeed(r"grep 'devicetree /EFI/nixos/[a-z0-9]\{32\}.*fromtext' /boot/loader/entries/nixos-generation-1-specialisation-something.conf")
+      '';
+  };
+
+  grub = runTestOn [ "aarch64-linux" ] {
+    name = "grub-devicetree";
+    meta.maintainers = with lib.maintainers; [
+      qbisi
+    ];
+
+    nodes.machine =
+      { pkgs, lib, ... }:
+      {
+        imports = [ common ];
+
+        boot.loader.grub = {
+          enable = true;
+          device = "nodev";
+          efiSupport = true;
+          efiInstallAsRemovable = true;
+        };
+      };
+
+    testScript =
+      { nodes, ... }:
+      ''
+        machine.start()
+        machine.wait_for_unit("multi-user.target")
+
+        machine.succeed("grep 'test model' /sys/firmware/devicetree/base/model")
+
+        machine.succeed(r"grep 'devicetree .*fromtext.dtb' /boot/grub/grub.cfg")
+      '';
+  };
+}
