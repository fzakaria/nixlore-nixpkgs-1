From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] driver installation handled by hardware.drivers, not acceleration
Date: Mon, 21 Oct 2024 06:59:01 +0000
Message-ID: <350161.patch.917ed406a843@nixpkgs.nixlore.dev>
In-Reply-To: <350161@nixpkgs.nixlore.dev>
References: <350161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350161/commits/917ed406a843d0d385580d6cb9a18c9fa6bb30dc
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/hardware/acceleration/default.nix | 96 ------------------
 .../modules/hardware/acceleration/opengl.nix  |  2 +-
 nixos/modules/hardware/drivers/default.nix    | 97 +++++++++++++++++++
 nixos/modules/module-list.nix                 |  2 +-
 nixos/modules/programs/steam.nix              |  2 +
 5 files changed, 101 insertions(+), 98 deletions(-)
 delete mode 100644 nixos/modules/hardware/acceleration/default.nix
 create mode 100644 nixos/modules/hardware/drivers/default.nix

diff --git a/nixos/modules/hardware/acceleration/default.nix b/nixos/modules/hardware/acceleration/default.nix
deleted file mode 100644
index aee0fedb5ba9..000000000000
--- a/nixos/modules/hardware/acceleration/default.nix
+++ /dev/null
@@ -1,96 +0,0 @@
-{
-  lib,
-  config,
-  pkgs,
-  ...
-}:
-
-let
-  inherit (lib)
-    mkOption
-    mkIf
-    mkRemovedOptionModule
-    mkEnableOption
-    optional
-    types
-    ;
-
-  this = config.hardware.acceleration;
-
-  envFor =
-    p:
-    p.buildEnv {
-      name = "drivers";
-      paths = map (selector: selector p) this.packages;
-    };
-in
-
-{
-  options.hardware.acceleration = {
-    packages = mkOption {
-      type = with types; listOf packageSelector;
-      description = ''
-        Driver packages to be added to the global driver library path.
-
-        If there is an option for your driver in {option}`hardware.drivers`, you should use that instead.
-      '';
-      default = [ ];
-    };
-
-    support32Bit =
-      mkEnableOption "32 bit drivers usable by 32 bit applications"
-      // mkOption { default = false; };
-
-    setLdLibraryPath = mkOption {
-      type = types.bool;
-      internal = true;
-      default = false;
-      description = ''
-        Whether the `LD_LIBRARY_PATH` environment variable
-        should be set to the locations of driver libraries. Drivers which
-        rely on overriding libraries should set this to true. Drivers which
-        support `libglvnd` and other dispatch libraries
-        instead of overriding libraries should not set this.
-      '';
-    };
-  };
-  imports = [
-    # (mkRemovedOptionModule
-    #   [
-    #     "hardware"
-    #     "opengl"
-    #   ]
-    #   "The hardware acceleration drivers have been refactored. Please use `hardware.acceleration` and `hardware.drivers` instead."
-    # )
-  ];
-
-  config = mkIf (this.packages != [ ]) {
-    assertions = [
-      {
-        assertion = this.support32Bit -> pkgs.stdenv.is64bit;
-        message = "Option support32Bit only makes sense on a 64-bit system.";
-      }
-      {
-        assertion =
-          this.support32Bit -> (config.boot.kernelPackages.kernel.features.ia32Emulation or false);
-        message = "Option support32Bit requires a kernel that supports 32bit emulation";
-      }
-    ];
-
-    systemd.tmpfiles.rules = [
-      "L+ /run/opengl-driver - - - - ${envFor pkgs}"
-      (
-        if pkgs.stdenv.is32bit then
-          "L+ /run/opengl-driver-32 - - - - opengl-driver"
-        else if this.support32Bit then
-          "L+ /run/opengl-driver-32 - - - - ${envFor pkgs.pkgsi686Linux}"
-        else
-          "r /run/opengl-driver-32"
-      )
-    ];
-
-    environment.sessionVariables.LD_LIBRARY_PATH = mkIf this.setLdLibraryPath (
-      [ "/run/opengl-driver/lib" ] ++ optional this.support32Bit "/run/opengl-driver-32/lib"
-    );
-  };
-}
diff --git a/nixos/modules/hardware/acceleration/opengl.nix b/nixos/modules/hardware/acceleration/opengl.nix
index ac87d257553a..df164b604eab 100644
--- a/nixos/modules/hardware/acceleration/opengl.nix
+++ b/nixos/modules/hardware/acceleration/opengl.nix
@@ -22,6 +22,6 @@ in
   };
 
   config = mkIf this.enable {
-    hardware.acceleration.packages = attrValues (filterAttrs (n: v: v != null) this.drivers);
+    hardware.drivers.packages = attrValues (filterAttrs (n: v: v != null) this.drivers);
   };
 }
diff --git a/nixos/modules/hardware/drivers/default.nix b/nixos/modules/hardware/drivers/default.nix
new file mode 100644
index 000000000000..0cae0560f040
--- /dev/null
+++ b/nixos/modules/hardware/drivers/default.nix
@@ -0,0 +1,97 @@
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
+  this = config.hardware.drivers;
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
+  options.hardware.drivers = {
+    packages = mkOption {
+      type = with types; listOf packageSelector;
+      description = ''
+        Driver packages to be added to the global driver library path.
+
+        If there is an option for your driver in {option}`hardware.drivers`, you should use that instead.
+      '';
+      default = [ ];
+      internal = true;
+    };
+
+    support32Bit =
+      mkEnableOption "32 bit drivers usable by 32 bit applications"
+      // mkOption { default = false; };
+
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
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 6e33380c3b74..aaf85707636d 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -46,7 +46,6 @@
   ./config/xdg/sounds.nix
   ./config/xdg/terminal-exec.nix
   ./config/zram.nix
-  ./hardware/acceleration/default.nix
   ./hardware/acceleration/opengl.nix
   ./hardware/acpilight.nix
   ./hardware/all-firmware.nix
@@ -63,6 +62,7 @@
   ./hardware/decklink.nix
   ./hardware/device-tree.nix
   ./hardware/digitalbitbox.nix
+  ./hardware/drivers/default.nix
   ./hardware/drivers/mesa.nix
   ./hardware/flipperzero.nix
   ./hardware/flirc.nix
diff --git a/nixos/modules/programs/steam.nix b/nixos/modules/programs/steam.nix
index e0305fe16acc..b2ee9706da35 100644
--- a/nixos/modules/programs/steam.nix
+++ b/nixos/modules/programs/steam.nix
@@ -178,7 +178,9 @@ in {
       # Steam games require OGL and VK
       api.opengl.enable = lib.mkDefault true;
       # api.vulkan.enable = mkDefault true; # TODO
+    };
 
+    hardware.drivers = {
       # Some games are 32bit-only
       support32Bit = lib.mkDefault true;
     };
