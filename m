From: "rnhmjoj" <rnhmjoj@inventati.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos: add boot.isVM option
Date: Tue, 18 Mar 2025 09:14:01 +0000
Message-ID: <390897.patch.2d90229b8144@nixpkgs.nixlore.dev>
In-Reply-To: <390897@nixpkgs.nixlore.dev>
References: <390897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390897/commits/2d90229b814435528a3795020dee72c0193cda51
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds an option, similar to boot.isContainer, to gate the
configuration of qemu-vm.nix behind, which is now imported by default.

This solves the longstanding issue that users would get errors about the
`virtualisation.*` not existing when used outside of the scope of
`virtualisation.vmVariant`, while at same time being listed in the NixOS
manual.
---
 nixos/lib/testing/nixos-test-base.nix              |  5 ++++-
 .../installer/tools/nixos-generate-config.pl       |  1 +
 nixos/modules/module-list.nix                      |  2 +-
 nixos/modules/profiles/nix-builder-vm.nix          |  3 +--
 nixos/modules/testing/test-instrumentation.nix     | 14 +-------------
 nixos/modules/virtualisation/build-vm.nix          |  2 +-
 nixos/modules/virtualisation/qemu-vm.nix           |  8 +++++++-
 nixos/tests/nixops/legacy/base-configuration.nix   |  1 -
 nixos/tests/nixos-rebuild-target-host.nix          |  3 ++-
 9 files changed, 18 insertions(+), 21 deletions(-)

diff --git a/nixos/lib/testing/nixos-test-base.nix b/nixos/lib/testing/nixos-test-base.nix
index 23358f2185b1..ab6672fe9dfa 100644
--- a/nixos/lib/testing/nixos-test-base.nix
+++ b/nixos/lib/testing/nixos-test-base.nix
@@ -7,8 +7,11 @@ let
 in
 {
   imports = [
-    ../../modules/virtualisation/qemu-vm.nix
     ../../modules/testing/test-instrumentation.nix # !!! should only get added for automated test runs
+    {
+      key = "is-vm";
+      boot.isVM = true;
+    }
     {
       key = "no-manual";
       documentation.nixos.enable = false;
diff --git a/nixos/modules/installer/tools/nixos-generate-config.pl b/nixos/modules/installer/tools/nixos-generate-config.pl
index 6f1e98a585bc..a0435e442725 100644
--- a/nixos/modules/installer/tools/nixos-generate-config.pl
+++ b/nixos/modules/installer/tools/nixos-generate-config.pl
@@ -306,6 +306,7 @@ if ($virt eq "parallels") {
 # Likewise for QEMU.
 if ($virt eq "qemu" || $virt eq "kvm" || $virt eq "bochs") {
     push @imports, "(modulesPath + \"/profiles/qemu-guest.nix\")";
+    push @attrs, "boot.isVM = true;";
 }
 
 # Also for Hyper-V.
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index d062381889fb..9bed97d34406 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1827,6 +1827,7 @@
   ./virtualisation/parallels-guest.nix
   ./virtualisation/podman/default.nix
   ./virtualisation/qemu-guest-agent.nix
+  ./virtualisation/qemu-vm.nix
   ./virtualisation/rosetta.nix
   ./virtualisation/spice-usb-redirection.nix
   ./virtualisation/virtualbox-guest.nix
@@ -1839,7 +1840,6 @@
   ./virtualisation/xen-dom0.nix
   {
     documentation.nixos.extraModules = [
-      ./virtualisation/qemu-vm.nix
       ./image/repart.nix
     ];
   }
diff --git a/nixos/modules/profiles/nix-builder-vm.nix b/nixos/modules/profiles/nix-builder-vm.nix
index 1f5eff8f133f..fb37d0401e27 100644
--- a/nixos/modules/profiles/nix-builder-vm.nix
+++ b/nixos/modules/profiles/nix-builder-vm.nix
@@ -26,14 +26,13 @@ in
 
 {
   imports = [
-    ../virtualisation/qemu-vm.nix
-
     # Avoid a dependency on stateVersion
     {
       disabledModules = [
         ../virtualisation/nixos-containers.nix
         ../services/x11/desktop-managers/xterm.nix
       ];
+      options.boot.isVM = true;
       # swraid's default depends on stateVersion
       config.boot.swraid.enable = false;
       options.boot.isContainer = lib.mkOption {
diff --git a/nixos/modules/testing/test-instrumentation.nix b/nixos/modules/testing/test-instrumentation.nix
index 073eeb7e6cbf..939278d0b111 100644
--- a/nixos/modules/testing/test-instrumentation.nix
+++ b/nixos/modules/testing/test-instrumentation.nix
@@ -147,19 +147,7 @@ in
     systemd.services."serial-getty@${qemu-common.qemuSerialDevice}".enable = false;
     systemd.services."serial-getty@hvc0".enable = false;
 
-    # Only set these settings when the options exist. Some tests (e.g. those
-    # that do not specify any nodes, or an empty attr set as nodes) will not
-    # have the QEMU module loaded and thuse these options can't and should not
-    # be set.
-    virtualisation = lib.optionalAttrs (options ? virtualisation.qemu) {
-      qemu = {
-        # NOTE: optionalAttrs
-        #       test-instrumentation.nix appears to be used without qemu-vm.nix, so
-        #       we avoid defining attributes if not possible.
-        # TODO: refactor such that test-instrumentation can import qemu-vm
-        package  = lib.mkDefault pkgs.qemu_test;
-      };
-    };
+    virtualisation.qemu.package = lib.mkDefault pkgs.qemu_test;
 
     boot.kernel.sysctl = {
       "kernel.hung_task_timeout_secs" = 600;
diff --git a/nixos/modules/virtualisation/build-vm.nix b/nixos/modules/virtualisation/build-vm.nix
index b9db26b78c23..ec27a068c646 100644
--- a/nixos/modules/virtualisation/build-vm.nix
+++ b/nixos/modules/virtualisation/build-vm.nix
@@ -11,7 +11,7 @@ let
     ;
 
   vmVariant = extendModules {
-    modules = [ ./qemu-vm.nix ];
+    modules = [ { boot.isVM = true; } ];
   };
 
   vmVariantWithBootLoader = vmVariant.extendModules {
diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
index 4772cedb4beb..adfd98a56f6e 100644
--- a/nixos/modules/virtualisation/qemu-vm.nix
+++ b/nixos/modules/virtualisation/qemu-vm.nix
@@ -385,6 +385,12 @@ in
 
   options = {
 
+    boot.isVM = mkOption {
+      type = types.bool;
+      default = false;
+      description = "Whether this NixOS machine is a QEMU virtual machine";
+    };
+
     virtualisation.fileSystems = options.fileSystems;
 
     virtualisation.memorySize = mkOption {
@@ -1071,7 +1077,7 @@ in
 
   };
 
-  config = {
+  config = lib.mkIf config.boot.isVM {
 
     assertions =
       lib.concatLists (
diff --git a/nixos/tests/nixops/legacy/base-configuration.nix b/nixos/tests/nixops/legacy/base-configuration.nix
index f7c15f3fe1ff..21e9266e1262 100644
--- a/nixos/tests/nixops/legacy/base-configuration.nix
+++ b/nixos/tests/nixops/legacy/base-configuration.nix
@@ -19,7 +19,6 @@ let
 in
 {
   imports = [
-    (modulesPath + "/virtualisation/qemu-vm.nix")
     (modulesPath + "/testing/test-instrumentation.nix")
   ];
   virtualisation.writableStore = true;
diff --git a/nixos/tests/nixos-rebuild-target-host.nix b/nixos/tests/nixos-rebuild-target-host.nix
index 78f189419fb1..b1c9da70ace4 100644
--- a/nixos/tests/nixos-rebuild-target-host.nix
+++ b/nixos/tests/nixos-rebuild-target-host.nix
@@ -87,7 +87,6 @@
       configFile = hostname: hostPkgs.writeText "configuration.nix" /* nix */ ''
         { lib, modulesPath, ... }: {
           imports = [
-            (modulesPath + "/virtualisation/qemu-vm.nix")
             (modulesPath + "/testing/test-instrumentation.nix")
             (modulesPath + "/../tests/common/user-account.nix")
             (lib.modules.importJSON ./target-configuration.json)
@@ -95,6 +94,8 @@
             ./hardware-configuration.nix
           ];
 
+          boot.isVM = true;
+
           boot.loader.grub = {
             enable = true;
             device = "/dev/vda";
