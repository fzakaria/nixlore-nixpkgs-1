From: "ChristianBingman" <christianbingman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/13] Create service for usbipd and automated mounting
Date: Sun, 13 Oct 2024 16:16:52 +0000
Message-ID: <348301.patch.6341462af8e0@nixpkgs.nixlore.dev>
In-Reply-To: <348301@nixpkgs.nixlore.dev>
References: <348301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348301/commits/6341462af8e0cf7cb2e6ceab0c8c6e1f0520e658
X-GitHub-Login: ChristianBingman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Creates a service for usbipd to run via a unit and add systemd services
for devices and automatically bind them via udev.
---
 nixos/modules/services/hardware/usbipd.nix | 75 ++++++++++++++++++++++
 1 file changed, 75 insertions(+)
 create mode 100755 nixos/modules/services/hardware/usbipd.nix

diff --git a/nixos/modules/services/hardware/usbipd.nix b/nixos/modules/services/hardware/usbipd.nix
new file mode 100755
index 000000000000..64511058ad7b
--- /dev/null
+++ b/nixos/modules/services/hardware/usbipd.nix
@@ -0,0 +1,75 @@
+{ lib, pkgs, config, ... }:
+with lib;
+let
+  cfg = config.services.usbipd;
+  device = types.submodule {
+    options = {
+      productid = mkOption {
+        type = types.str;
+      };
+      vendorid = mkOption {
+        type = types.str;
+      };
+    };
+  };
+in {
+  options.services.usbipd = {
+    enable = mkEnableOption "usbip server";
+    kernelPackage = mkOption {
+      type = types.package;
+      default = config.boot.kernelPackages.usbip;
+      description = "The kernel module package to install.";
+    };
+    devices = mkOption {
+      type = types.listOf device;
+      default = [];
+      description = "List of USB devices to watch and automatically export.";
+      example = {
+        productid = "xxxx";
+        vendorid = "xxxx";
+      };
+    };
+    openFirewall = mkOption {
+      type = types.bool;
+      default = true;
+      description = "Open port 3240 for usbipd";
+      example = false;
+    };
+  };
+
+  config = mkIf cfg.enable {
+    boot.extraModulePackages = [ cfg.kernelPackage ];
+    boot.kernelModules = [ "usbip-core" "usbip-host" ];
+    networking.firewall.allowedTCPPorts = mkIf cfg.openFirewall [ 3240 ];
+    services.udev.extraRules = strings.concatLines 
+      ((map (dev: 
+        "ACTION==\"add\", SUBSYSTEM==\"usb\", ATTRS{idProduct}==\"${dev.productid}\", ATTRS{idVendor}==\"${dev.vendorid}\", RUN+=\"${pkgs.systemd}/bin/systemctl restart usbip-${dev.vendorid}:${dev.productid}.service\"") cfg.devices));
+
+    systemd.services = (builtins.listToAttrs (map (dev: { name = "usbip-${dev.vendorid}:${dev.productid}"; value = {
+          after = [ "usbipd.service" ];
+          script = ''
+            set +e
+            devices=$(${cfg.kernelPackage}/bin/usbip list -l | grep -E "^.*- busid.*(${dev.vendorid}:${dev.productid})" )
+            output=$(${cfg.kernelPackage}/bin/usbip -d bind -b $(echo $devices | ${pkgs.gawk}/bin/awk '{ print $3 }') 2>&1)
+            code=$?
+
+            echo $output
+            if [[ $output =~ "already bound" ]]; then
+              exit 0
+            else
+              exit $code
+            fi
+          '';
+          serviceConfig.Type = "oneshot";
+          serviceConfig.RemainAfterExit = true;
+          restartTriggers = [ "usbipd.service" ];
+        };
+      }) cfg.devices)) // {
+        usbipd = {
+          wantedBy = [ "multi-user.target" ];
+          serviceConfig.ExecStart = "${cfg.kernelPackage}/bin/usbipd -D";
+          serviceConfig.Type = "forking";
+        };
+      };
+  };
+}
