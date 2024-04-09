From: "Steffen Vogel" <post@steffenvogel.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] nixos/ethercat: init module
Date: Tue, 09 Apr 2024 22:49:08 +0000
Message-ID: <302959.patch.b51ca578ae50@nixpkgs.nixlore.dev>
In-Reply-To: <302959@nixpkgs.nixlore.dev>
References: <302959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302959/commits/b51ca578ae500cbcabd7af2df97ce2deb9ef00d8
X-GitHub-Login: stv0g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/network/ethercat.nix | 79 +++++++++++++++++++++
 nixos/modules/module-list.nix               |  1 +
 2 files changed, 80 insertions(+)
 create mode 100644 nixos/modules/hardware/network/ethercat.nix

diff --git a/nixos/modules/hardware/network/ethercat.nix b/nixos/modules/hardware/network/ethercat.nix
new file mode 100644
index 000000000000..4301161140cf
--- /dev/null
+++ b/nixos/modules/hardware/network/ethercat.nix
@@ -0,0 +1,79 @@
+{
+  lib,
+  pkgs,
+  config,
+  ...
+}:
+let
+  cfg = config.hardware.ethercat;
+
+  macAddress = lib.types.strMatching "^([0-9A-Fa-f]{2}:){5}([0-9A-Fa-f]{2})$";
+
+  master = lib.types.submodule {
+    options = {
+      primary = lib.mkOption {
+        description = "MAC address of an network interface to use for the EtherCAT master.";
+        type = macAddress;
+      };
+      backup = lib.mkOption {
+        description = "MAC address of an network interface to use as a backup for the EtherCAT master.";
+        type = lib.types.nullOr macAddress;
+      };
+    };
+  };
+in
+{
+  options.hardware.ethercat = {
+    enable = lib.mkEnableOption "EtherCAT master support";
+
+    masters = lib.mkOption {
+      type = lib.types.listOf master;
+      default = [ ];
+      description = ''
+        A list of EtherCAT master interfaces to configure.
+      '';
+    };
+
+    deviceModules = lib.mkOption {
+      description = ''
+        A list of driver modules to load for EtherCAT operation.
+      '';
+      type = lib.types.listOf (
+        lib.types.enum [
+          "8139too"
+          "e100"
+          "e1000"
+          "e1000e"
+          "r8169"
+          "generic"
+          "ccat"
+          "igb"
+          "igc"
+          "genet"
+          "dwmac-intel"
+          "stmmac-pci"
+        ]
+      );
+      default = [ "generic" ];
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    boot = {
+      extraModulePackages = [ config.boot.kernelPackages.ethercat ];
+      kernelModules = [ "ec_master" ] ++ map (m: "ec_${m}") cfg.deviceModules;
+      blacklistedKernelModules = builtins.filter (m: m != "generic" && m != "ccat") cfg.deviceModules;
+
+      extraModprobeConfig =
+        let
+          mainDevices = map (m: m.primary) cfg.masters;
+          backupDevices = map (m: "") cfg.masters;
+        in
+        ''
+          options ec_master main_devices=${builtins.concatStringsSep "," mainDevices} backup_devices=${builtins.concatStringsSep "," backupDevices}
+        '';
+    };
+
+    environment.systemPackages = [ pkgs.ethercat ];
+  };
+}
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index d3963d6114cc..df294785c5a5 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -83,6 +83,7 @@
   ./hardware/mcelog.nix
   ./hardware/network/ath-user-regd.nix
   ./hardware/network/b43.nix
+  ./hardware/network/ethercat.nix
   ./hardware/network/eg25-manager.nix
   ./hardware/network/intel-2200bg.nix
   ./hardware/new-lg4ff.nix
