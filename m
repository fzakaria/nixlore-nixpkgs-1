From: "Atemu" <atemu.main@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] working PoC
Date: Mon, 21 Oct 2024 06:58:59 +0000
Message-ID: <350161.patch.b4372e347158@nixpkgs.nixlore.dev>
In-Reply-To: <350161@nixpkgs.nixlore.dev>
References: <350161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350161/commits/b4372e347158bfd58b8fcdb0275b35a135f882fc
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/hardware/acceleration/default.nix | 94 +++++++++++++++++++
 .../modules/hardware/acceleration/opengl.nix  | 22 +++--
 nixos/modules/hardware/drivers/mesa.nix       |  2 +-
 nixos/modules/module-list.nix                 |  5 +-
 4 files changed, 110 insertions(+), 13 deletions(-)
 create mode 100644 nixos/modules/hardware/acceleration/default.nix

diff --git a/nixos/modules/hardware/acceleration/default.nix b/nixos/modules/hardware/acceleration/default.nix
new file mode 100644
index 000000000000..51e9a40b29fd
--- /dev/null
+++ b/nixos/modules/hardware/acceleration/default.nix
@@ -0,0 +1,94 @@
+{
+  lib,
+  config,
+  pkgs,
+  ...
+}:
+
+let
+  inherit (lib)
+    mkOption
+    mkIf
+    mkRemovedOptionModule
+    mkEnableOption
+    optional
+    types
+    ;
+
+  this = config.hardware.acceleration;
+
+  envFor =
+    p:
+    p.buildEnv {
+      name = "drivers";
+      paths = map (selector: selector p) this.packages;
+    };
+in
+
+{
+  options.hardware.acceleration = {
+    packages = mkOption {
+      type = with types; listOf packageSelector;
+      description = ''
+        Driver packages to be added to the global driver library path.
+
+        If there is an option for your driver in {option}`hardware.drivers`, you should use that instead.
+      '';
+    };
+
+    support32Bit =
+      mkEnableOption "32 bit drivers usable by 32 bit applications"
+      // mkOption { default = false; };
+    setLdLibraryPath = mkOption {
+      type = types.bool;
+      internal = true;
+      default = false;
+      description = ''
+        Whether the `LD_LIBRARY_PATH` environment variable
+        should be set to the locations of driver libraries. Drivers which
+        rely on overriding libraries should set this to true. Drivers which
+        support `libglvnd` and other dispatch libraries
+        instead of overriding libraries should not set this.
+      '';
+    };
+  };
+  imports = [
+    # (mkRemovedOptionModule
+    #   [
+    #     "hardware"
+    #     "opengl"
+    #   ]
+    #   "The hardware acceleration drivers have been refactored. Please use `hardware.acceleration` and `hardware.drivers` instead."
+    # )
+  ];
+
+  config = mkIf (this.packages != [ ]) {
+    assertions = [
+      {
+        assertion = this.support32Bit -> pkgs.stdenv.is64bit;
+        message = "Option support32Bit only makes sense on a 64-bit system.";
+      }
+      {
+        assertion =
+          this.support32Bit -> (config.boot.kernelPackages.kernel.features.ia32Emulation or false);
+        message = "Option support32Bit requires a kernel that supports 32bit emulation";
+      }
+    ];
+
+    systemd.tmpfiles.rules = [
+      "L+ /run/opengl-driver - - - - ${envFor pkgs}"
+      (
+        if pkgs.stdenv.is32bit then
+          "L+ /run/opengl-driver-32 - - - - opengl-driver"
+        else if this.support32Bit then
+          "L+ /run/opengl-driver-32 - - - - ${envFor pkgs.pkgsi686Linux}"
+        else
+          "r /run/opengl-driver-32"
+      )
+    ];
+
+    environment.sessionVariables.LD_LIBRARY_PATH = mkIf this.setLdLibraryPath (
+      [ "/run/opengl-driver/lib" ] ++ optional this.support32Bit "/run/opengl-driver-32/lib"
+    );
+  };
+}
diff --git a/nixos/modules/hardware/acceleration/opengl.nix b/nixos/modules/hardware/acceleration/opengl.nix
index 01d4f20421e5..ac87d257553a 100644
--- a/nixos/modules/hardware/acceleration/opengl.nix
+++ b/nixos/modules/hardware/acceleration/opengl.nix
@@ -1,12 +1,14 @@
-{ lib, ... }:
+{ lib, config, ... }:
 
 let
-  inherit (lib) mkEnableOption mkOption;
-  inherit (lib.types) attrsOf functionTo package;
+  inherit (lib) mkEnableOption mkOption mkIf attrValues filterAttrs;
+  inherit (lib.types) attrsOf nullOr packageSelector;
+
+  this = config.hardware.acceleration.api.opengl;
 in
 
 {
-  options.hardware.acceleration.opengl = {
+  options.hardware.acceleration.api.opengl = {
     enable = mkEnableOption ''
       the Open Graphics Layer acceleration API.
 
@@ -14,12 +16,12 @@ in
     '';
 
     drivers = mkOption {
-      # type = attrsOf (submodule {
-      #   options = {
-      #     "64" =
-      #   };
-      # });
-      # type = attrsOf (functionTo package);
+      default = { };
+      type = attrsOf (nullOr (packageSelector));
     };
   };
+
+  config = mkIf this.enable {
+    hardware.acceleration.packages = attrValues (filterAttrs (n: v: v != null) this.drivers);
+  };
 }
diff --git a/nixos/modules/hardware/drivers/mesa.nix b/nixos/modules/hardware/drivers/mesa.nix
index 3f2014a226d7..3eca786e2946 100644
--- a/nixos/modules/hardware/drivers/mesa.nix
+++ b/nixos/modules/hardware/drivers/mesa.nix
@@ -22,7 +22,7 @@ in
   };
 
   config = mkIf this.enable {
-    hardware.acceleration = genAttrs (this.package pkgs).passthru.apis (name: if true then { } else {
+    hardware.acceleration.api = genAttrs (this.package pkgs).passthru.apis (name: {
       drivers.mesa = this.package;
     });
   };
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 5de56f78362b..6e33380c3b74 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -46,6 +46,8 @@
   ./config/xdg/sounds.nix
   ./config/xdg/terminal-exec.nix
   ./config/zram.nix
+  ./hardware/acceleration/default.nix
+  ./hardware/acceleration/opengl.nix
   ./hardware/acpilight.nix
   ./hardware/all-firmware.nix
   ./hardware/bladeRF.nix
@@ -61,6 +63,7 @@
   ./hardware/decklink.nix
   ./hardware/device-tree.nix
   ./hardware/digitalbitbox.nix
+  ./hardware/drivers/mesa.nix
   ./hardware/flipperzero.nix
   ./hardware/flirc.nix
   ./hardware/gkraken.nix
@@ -1730,8 +1733,6 @@
   ./virtualisation/waydroid.nix
   ./virtualisation/xe-guest-utilities.nix
   ./virtualisation/xen-dom0.nix
-  ./hardware/drivers/mesa.nix
-  ./hardware/acceleration/opengl.nix
   {
     documentation.nixos.extraModules = [
       ./virtualisation/qemu-vm.nix
