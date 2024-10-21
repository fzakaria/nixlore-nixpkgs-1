From: "Atemu" <atemu.main@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] initial wip
Date: Mon, 21 Oct 2024 06:58:58 +0000
Message-ID: <350161.patch.82f1fd019acc@nixpkgs.nixlore.dev>
In-Reply-To: <350161@nixpkgs.nixlore.dev>
References: <350161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350161/commits/82f1fd019acc0dbc2e6e033b996ca46327731024
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/options.nix                               | 38 +++++++++++++++++++
 .../modules/hardware/acceleration/opengl.nix  | 25 ++++++++++++
 nixos/modules/hardware/drivers/mesa.nix       | 29 ++++++++++++++
 nixos/modules/module-list.nix                 |  2 +
 pkgs/development/libraries/mesa/default.nix   |  2 +
 5 files changed, 96 insertions(+)
 create mode 100644 nixos/modules/hardware/acceleration/opengl.nix
 create mode 100644 nixos/modules/hardware/drivers/mesa.nix

diff --git a/lib/options.nix b/lib/options.nix
index f4d0d9d36cfc..1e6ba617fc8f 100644
--- a/lib/options.nix
+++ b/lib/options.nix
@@ -182,6 +182,7 @@ rec {
        }
        => { ...; default = pkgs.javaPackages.openjfx20; defaultText = literalExpression "pkgs.javaPackages.openjfx20"; description = "The OpenJFX package to use."; type = package; }
   */
+
   mkPackageOption =
     # Package set (an instantiation of nixpkgs such as pkgs in modules or another package set)
     pkgs:
@@ -220,6 +221,43 @@ rec {
           (if isList example then "${pkgsText}." + concatStringsSep "." example else example);
       });
 
+  # TODO make nicer
+  mkPackageOption' =
+      # Name for the package, shown in option description
+      name:
+      {
+        # Whether the package can be null, for example to disable installing a package altogether (defaults to false)
+        nullable ? false,
+        # The attribute path where the default package is located (may be omitted, in which case it is copied from `name`)
+        default ? name,
+        # A string or an attribute path to use as an example (may be omitted)
+        example ? null,
+        # Additional text to include in the option description (may be omitted)
+        extraDescription ? "",
+        # Representation of the package set passed as pkgs (defaults to `"pkgs"`)
+        pkgsText ? "pkgs"
+      }:
+      let
+        name' = if isList name then last name else name;
+        default' = if isList default then default else [ default ];
+        defaultText = concatStringsSep "." default';
+        defaultValue = pkgs: attrByPath default'
+          (throw "${defaultText} cannot be found in ${pkgsText}") pkgs;
+        defaults = if default != null then {
+          default = defaultValue;
+          defaultText = literalExpression ("${pkgsText}." + defaultText);
+        } else optionalAttrs nullable {
+          default = null;
+        };
+      in mkOption (defaults // {
+        description = "The ${name'} package to use."
+          + (if extraDescription == "" then "" else " ") + extraDescription;
+        type = with lib.types; functionTo ((if nullable then nullOr else lib.id) package);
+      } // optionalAttrs (example != null) {
+        example = literalExpression
+          (if isList example then "${pkgsText}." + concatStringsSep "." example else example);
+      });
+
   /* Deprecated alias of mkPackageOption, to be removed in 25.05.
      Previously used to create options with markdown documentation, which is no longer required.
   */
diff --git a/nixos/modules/hardware/acceleration/opengl.nix b/nixos/modules/hardware/acceleration/opengl.nix
new file mode 100644
index 000000000000..01d4f20421e5
--- /dev/null
+++ b/nixos/modules/hardware/acceleration/opengl.nix
@@ -0,0 +1,25 @@
+{ lib, ... }:
+
+let
+  inherit (lib) mkEnableOption mkOption;
+  inherit (lib.types) attrsOf functionTo package;
+in
+
+{
+  options.hardware.acceleration.opengl = {
+    enable = mkEnableOption ''
+      the Open Graphics Layer acceleration API.
+
+      This is commonly used by graphical applications, desktop environments and games.
+    '';
+
+    drivers = mkOption {
+      # type = attrsOf (submodule {
+      #   options = {
+      #     "64" =
+      #   };
+      # });
+      # type = attrsOf (functionTo package);
+    };
+  };
+}
diff --git a/nixos/modules/hardware/drivers/mesa.nix b/nixos/modules/hardware/drivers/mesa.nix
new file mode 100644
index 000000000000..3f2014a226d7
--- /dev/null
+++ b/nixos/modules/hardware/drivers/mesa.nix
@@ -0,0 +1,29 @@
+{ config, lib, pkgs, ... }:
+
+let
+  this = config.hardware.drivers.mesa;
+  inherit (lib) mkIf genAttrs;
+  inherit (lib.options) mkPackageOption' mkEnableOption mkOption;
+  inherit (lib.types) attrsOf submodule;
+in
+
+{
+  options.hardware.drivers.mesa = {
+    enable = mkEnableOption ''
+      the Mesa 3D Graphics Library.
+
+      This provides many open graphics APIs for common hardware accelerators such as GPUs and TPUs.
+    '';
+
+    package = mkPackageOption' "mesa" {
+      # defaultPackage = "mesa";
+      # defaultText = "pkgs: pkgs.mesa";
+    };
+  };
+
+  config = mkIf this.enable {
+    hardware.acceleration = genAttrs (this.package pkgs).passthru.apis (name: if true then { } else {
+      drivers.mesa = this.package;
+    });
+  };
+}
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 6f5357382dc5..5de56f78362b 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1730,6 +1730,8 @@
   ./virtualisation/waydroid.nix
   ./virtualisation/xe-guest-utilities.nix
   ./virtualisation/xen-dom0.nix
+  ./hardware/drivers/mesa.nix
+  ./hardware/acceleration/opengl.nix
   {
     documentation.nixos.extraModules = [
       ./virtualisation/qemu-vm.nix
diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
index f5d44ff4623a..998cb8543c44 100644
--- a/pkgs/development/libraries/mesa/default.nix
+++ b/pkgs/development/libraries/mesa/default.nix
@@ -385,6 +385,8 @@ in stdenv.mkDerivation {
     inherit (libglvnd) driverLink;
     inherit llvmPackages;
 
+    apis = [ "opengl" ];
+
     tests.devDoesNotDependOnLLVM = stdenv.mkDerivation {
       name = "mesa-dev-does-not-depend-on-llvm";
       buildCommand = ''
