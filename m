From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] nixos/tests/limine: add devicetree test
Date: Thu, 03 Dec 2026 09:45:21 +0000
Message-ID: <597007.patch.d0218cb58325@nixpkgs.nixlore.dev>
In-Reply-To: <597007@nixpkgs.nixlore.dev>
References: <597007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597007/commits/d0218cb583256208a90da2df8d6a82cd4b99f09c
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Opus 5.5
---
 nixos/tests/limine/default.nix    |   1 +
 nixos/tests/limine/devicetree.nix | 101 ++++++++++++++++++++++++++++++
 2 files changed, 102 insertions(+)
 create mode 100644 nixos/tests/limine/devicetree.nix

diff --git a/nixos/tests/limine/default.nix b/nixos/tests/limine/default.nix
index 35eddeed4759..4cfb3fed51e8 100644
--- a/nixos/tests/limine/default.nix
+++ b/nixos/tests/limine/default.nix
@@ -7,6 +7,7 @@ let
     additionalFiles = ./additional-files.nix;
     bios = ./bios.nix;
     checksum = ./checksum.nix;
+    devicetree = ./devicetree.nix;
     secureBoot = ./secure-boot.nix;
     specialisations = ./specialisations.nix;
     stableEntry = ./stable-entry.nix;
diff --git a/nixos/tests/limine/devicetree.nix b/nixos/tests/limine/devicetree.nix
new file mode 100644
index 000000000000..fbe225f08322
--- /dev/null
+++ b/nixos/tests/limine/devicetree.nix
@@ -0,0 +1,101 @@
+{ lib, pkgs, ... }:
+let
+  # The root node only carries a marker, so on aarch64 Linux still finds the
+  # devices through the firmware's ACPI tables. Both blobs are at the same path
+  # in their package, as blobs below a vendor directory are.
+  dtbs =
+    name:
+    pkgs.runCommand "dtbs-${name}" { nativeBuildInputs = [ pkgs.buildPackages.dtc ]; } ''
+      mkdir -p $out/vendor
+      echo '/dts-v1/; / { nixos-test = "${name}"; chosen { }; };' \
+        | dtc -I dts -O dtb -o $out/vendor/board.dtb
+    '';
+  deviceTree = name: {
+    enable = true;
+    name = "vendor/board.dtb";
+    package = lib.mkForce (dtbs name);
+  };
+  # Booted with Limine.
+  names = [
+    "a"
+    "b"
+  ];
+in
+{
+  name = "devicetree";
+  meta = {
+    inherit (pkgs.limine.meta) maintainers;
+  };
+
+  nodes.machine =
+    { ... }:
+    {
+      virtualisation.useBootLoader = true;
+      virtualisation.useEFIBoot = true;
+
+      boot.loader.limine.enable = true;
+      boot.loader.limine.efiSupport = true;
+      boot.loader.timeout = 0;
+
+      environment.systemPackages = [ pkgs.dtc ];
+
+      specialisation =
+        lib.genAttrs names (name: {
+          configuration.hardware.deviceTree = deviceTree name;
+        })
+        // {
+          # Records its blob like generations built with systemd-boot did.
+          systemdBoot.configuration = {
+            hardware.deviceTree = deviceTree "systemdBoot";
+            boot.loader.limine.enable = lib.mkForce false;
+            boot.loader.systemd-boot.enable = true;
+          };
+        };
+    };
+
+  testScript =
+    { nodes, ... }:
+    let
+      specialisations = lib.genAttrs (names ++ [ "systemdBoot" ]) (name: {
+        toplevel = nodes.machine.specialisation.${name}.configuration.system.build.toplevel;
+        dtb = "${dtbs name}/vendor/board.dtb";
+        installed = "${baseNameOf (dtbs name)}-vendor-board.dtb";
+      });
+    in
+    ''
+      specialisations = ${builtins.toJSON specialisations}
+      names = ${builtins.toJSON names}
+
+      machine.start()
+      machine.wait_for_unit("multi-user.target")
+
+      conf = machine.succeed("cat /boot/limine/limine.conf")
+      dtb_paths = [line for line in conf.splitlines() if line.startswith("dtb_path: ")]
+      assert len(dtb_paths) == len(specialisations), conf
+
+      for name, spec in specialisations.items():
+          with subtest(f"Specialisation {name} installs its own devicetree blob"):
+              assert any(
+                  line.startswith(f"dtb_path: boot():/limine/dtbs/{spec['installed']}#")
+                  for line in dtb_paths
+              ), conf
+              machine.succeed(f"cmp /boot/limine/dtbs/{spec['installed']} {spec['dtb']}")
+    ''
+    # Limine passes devicetree blobs to Linux only on non-x86 platforms.
+    + lib.optionalString (!pkgs.stdenv.hostPlatform.isx86) ''
+      with subtest("Without a devicetree blob, Linux gets the firmware's"):
+          machine.fail("fdtget /sys/firmware/fdt / nixos-test")
+
+      for name in names:
+          spec = specialisations[name]
+          with subtest(f"Linux gets the devicetree blob of specialisation {name}"):
+              machine.succeed(f"{spec['toplevel']}/bin/switch-to-configuration boot")
+              machine.shutdown()
+              machine.start()
+              machine.wait_for_unit("multi-user.target")
+              booted = machine.succeed("readlink /run/booted-system").strip()
+              assert booted == spec["toplevel"], booted
+              marker = machine.succeed("fdtget /sys/firmware/fdt / nixos-test").strip()
+              assert marker == name, marker
+    '';
+}
