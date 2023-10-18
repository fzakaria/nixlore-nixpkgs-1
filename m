From: "Richard Marko" <srk@48.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] nixos/tests/uboot: add timeout tests
Date: Wed, 18 Oct 2023 07:51:55 +0000
Message-ID: <261775.patch.b6aa363fff52@nixpkgs.nixlore.dev>
In-Reply-To: <261775@nixpkgs.nixlore.dev>
References: <261775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261775/commits/b6aa363fff52131a4f329c8cdde8b4896e50aa58
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/uboot.nix | 73 +++++++++++++++++++++++++++++++++++++++++--
 1 file changed, 71 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/uboot.nix b/nixos/tests/uboot.nix
index f898373a32b4..37ca32ca8da1 100644
--- a/nixos/tests/uboot.nix
+++ b/nixos/tests/uboot.nix
@@ -4,11 +4,12 @@
 }:
 let
   testing = import ../lib/testing-python.nix { inherit system pkgs; };
-  biosBin = pkgs.runCommand "u-boot.rom" {}
+  makeBiosBin = pkg: pkgs.runCommand "u-boot.rom" {}
   ''
     mkdir $out
-    cp ${pkgs.ubootQemuX86}/u-boot.rom $out/bios.bin
+    cp ${pkg}/u-boot.rom $out/bios.bin
   '';
+  biosBin = makeBiosBin pkgs.ubootQemuX86;
 in {
   extlinuxSimple = testing.makeTest {
     name = "ubootExtlinuxSimple";
@@ -62,4 +63,72 @@ in {
         machine.wait_for_unit("multi-user.target")
       '';
   };
+
+  # test for boot.loader.timeout = null
+  # which should cause uboot to display menu
+  # until selection is made
+  extlinuxNullTimeout = testing.makeTest {
+    name = "ubootExtlinuxNullTimeout";
+
+    nodes.machine = { ... }: {
+      boot.loader.grub.enable = false;
+      boot.loader.generic-extlinux-compatible.enable = true;
+      boot.loader.timeout = null;
+
+      virtualisation.bios = biosBin;
+      virtualisation.useBootLoader = true;
+      virtualisation.qemu.options = [ "-accel tcg" ];
+    };
+
+    testScript =
+      ''
+        start_all()
+        machine.wait_for_console_text("NixOS - Default")
+        machine.send_monitor_command("sendkey 1")
+        machine.send_monitor_command("sendkey ret")
+        machine.wait_for_unit("multi-user.target")
+      '';
+  };
+
+  # test for boot.loader.timeout = 0
+  # which should cause uboot to skip menu
+  # and boot instantly
+  extlinuxZeroTimeout = testing.makeTest {
+    name = "ubootExtlinuxZeroTimeout";
+
+    nodes.machine = { ... }:
+    let
+      # we use a customized uboot here
+      # that won't allow breaking boot w/o Ctrl-C
+      unbreakable = pkgs.ubootQemuX86.override {
+        extraConfig =
+          pkgs.ubootQemuX86.extraConfig +
+          ''
+            CONFIG_BOOTDELAY=0
+            CONFIG_AUTOBOOT_KEYED=y
+            CONFIG_AUTOBOOT_KEYED_CTRLC=y
+            CONFIG_AUTOBOOT_PROMPT="Hit Ctrl-C to abort in %d\n"
+          '';
+      };
+      unbreakableBiosBin = makeBiosBin unbreakable;
+    in
+    {
+      boot.loader.grub.enable = false;
+      boot.loader.generic-extlinux-compatible.enable = true;
+      boot.loader.timeout = 0;
+
+      virtualisation.bios = unbreakableBiosBin;
+      virtualisation.useBootLoader = true;
+      virtualisation.qemu.options = [ "-accel tcg" ];
+    };
+
+    testScript =
+      ''
+        start_all()
+        for i in range(100):
+          machine.send_monitor_command("sendkey ret")
+        machine.wait_for_unit("multi-user.target")
+      '';
+  };
+
 }
