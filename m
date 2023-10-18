From: "Richard Marko" <srk@48.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] nixos/tests/uboot: (re)init
Date: Wed, 18 Oct 2023 07:51:53 +0000
Message-ID: <261775.patch.e86d1f620992@nixpkgs.nixlore.dev>
In-Reply-To: <261775@nixpkgs.nixlore.dev>
References: <261775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261775/commits/e86d1f62099281dedc202f074d17fd8a641c9c9f
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Move from boot tests, modernize, add test w/o sd-card image.
---
 .../installer/sd-card/sd-image-x86_64.nix     |  2 +-
 nixos/tests/all-tests.nix                     |  1 +
 nixos/tests/boot.nix                          | 36 ----------
 nixos/tests/uboot.nix                         | 65 +++++++++++++++++++
 4 files changed, 67 insertions(+), 37 deletions(-)
 create mode 100644 nixos/tests/uboot.nix

diff --git a/nixos/modules/installer/sd-card/sd-image-x86_64.nix b/nixos/modules/installer/sd-card/sd-image-x86_64.nix
index b44c0a4eeca5..387246d8d030 100644
--- a/nixos/modules/installer/sd-card/sd-image-x86_64.nix
+++ b/nixos/modules/installer/sd-card/sd-image-x86_64.nix
@@ -1,7 +1,7 @@
 # To build, use:
 # nix-build nixos -I nixos-config=nixos/modules/installer/sd-card/sd-image-x86_64.nix -A config.system.build.sdImage
 
-# This image is primarily used in NixOS tests (boot.nix) to test `boot.loader.generic-extlinux-compatible`.
+# This image is primarily used in NixOS tests (uboot.nix) to test `boot.loader.generic-extlinux-compatible`.
 { config, lib, pkgs, ... }:
 
 {
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 2d774bc19579..c4f35645dbb3 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -844,6 +844,7 @@ in {
   tuxguitar = handleTest ./tuxguitar.nix {};
   twingate = runTest ./twingate.nix;
   typesense = handleTest ./typesense.nix {};
+  uboot = handleTestOn ["x86_64-linux"] ./uboot.nix {};
   ucarp = handleTest ./ucarp.nix {};
   udisks2 = handleTest ./udisks2.nix {};
   ulogd = handleTest ./ulogd/ulogd.nix {};
diff --git a/nixos/tests/boot.nix b/nixos/tests/boot.nix
index ec2a9f6527c9..0a6a276c8008 100644
--- a/nixos/tests/boot.nix
+++ b/nixos/tests/boot.nix
@@ -18,16 +18,6 @@ let
       ];
     }).config.system.build.isoImage;
 
-  sd =
-    (import ../lib/eval-config.nix {
-      inherit system;
-      modules = [
-        ../modules/installer/sd-card/sd-image-x86_64.nix
-        ../modules/testing/test-instrumentation.nix
-        { sdImage.compressImage = false; }
-      ];
-    }).config.system.build.sdImage;
-
   pythonDict = params: "\n    {\n        ${concatStringsSep ",\n        " (mapAttrsToList (name: param: "\"${name}\": \"${param}\"") params)},\n    }\n";
 
   makeBootTest = name: extraConfig:
@@ -119,30 +109,4 @@ in {
     };
 
     biosNetboot = makeNetbootTest "bios" {};
-
-    ubootExtlinux = let
-      sdImage = "${sd}/sd-image/${sd.imageName}";
-      mutableImage = "/tmp/linked-image.qcow2";
-
-      machineConfig = pythonDict {
-        bios = "${pkgs.ubootQemuX86}/u-boot.rom";
-        qemuFlags = "-m 768 -machine type=pc,accel=tcg -drive file=${mutableImage},if=ide,format=qcow2";
-      };
-    in makeTest {
-      name = "boot-uboot-extlinux";
-      nodes = { };
-      testScript = ''
-        import os
-
-        # Create a mutable linked image backed by the read-only SD image
-        if os.system("qemu-img create -f qcow2 -F raw -b ${sdImage} ${mutableImage}") != 0:
-            raise RuntimeError("Could not create mutable linked image")
-
-        machine = create_machine(${machineConfig})
-        machine.start()
-        machine.wait_for_unit("multi-user.target")
-        machine.succeed("nix store verify -r --no-trust --option experimental-features nix-command /run/current-system")
-        machine.shutdown()
-      '';
-    };
 }
diff --git a/nixos/tests/uboot.nix b/nixos/tests/uboot.nix
new file mode 100644
index 000000000000..f898373a32b4
--- /dev/null
+++ b/nixos/tests/uboot.nix
@@ -0,0 +1,65 @@
+{ system ? builtins.currentSystem,
+  config ? {},
+  pkgs ? import ../.. { inherit system config; }
+}:
+let
+  testing = import ../lib/testing-python.nix { inherit system pkgs; };
+  biosBin = pkgs.runCommand "u-boot.rom" {}
+  ''
+    mkdir $out
+    cp ${pkgs.ubootQemuX86}/u-boot.rom $out/bios.bin
+  '';
+in {
+  extlinuxSimple = testing.makeTest {
+    name = "ubootExtlinuxSimple";
+
+    nodes.machine = { ... }: {
+      boot.loader.grub.enable = false;
+      boot.loader.generic-extlinux-compatible.enable = true;
+
+      virtualisation.bios = biosBin;
+      virtualisation.useBootLoader = true;
+      virtualisation.qemu.options = [ "-accel tcg" ];
+    };
+
+    testScript =
+      ''
+        start_all()
+        machine.wait_for_unit("multi-user.target")
+      '';
+  };
+
+  extlinuxSD = testing.makeTest {
+    name = "ubootExtlinuxSD";
+
+    nodes.machine = { ... }:
+
+    {
+      virtualisation.bios = biosBin;
+      virtualisation.qemu.options = [ "-accel tcg" ];
+    };
+
+    testScript =
+    let
+      sd =
+        (import ../lib/eval-config.nix {
+          inherit system;
+          modules = [
+            ../modules/installer/sd-card/sd-image-x86_64.nix
+            ../modules/testing/test-instrumentation.nix
+            { sdImage.compressImage = false; }
+          ];
+        }).config.system.build.sdImage;
+      sdImage = "${sd}/sd-image/${sd.imageName}";
+      mutableImage = "/tmp/linked-image.qcow2";
+    in
+      ''
+        import os
+        if os.system("qemu-img create -f qcow2 -F raw -b ${sdImage} ${mutableImage}") != 0:
+            raise RuntimeError("Could not create mutable linked image")
+        os.environ['NIX_DISK_IMAGE'] = '${mutableImage}'
+        start_all()
+        machine.wait_for_unit("multi-user.target")
+      '';
+  };
+}
