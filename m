From: "Ryan Horiguchi" <ryan.horiguchi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/frr_exporter: init
Date: Mon, 19 Aug 2024 12:28:33 +0000
Message-ID: <335801.patch.2b139d3b1e99@nixpkgs.nixlore.dev>
In-Reply-To: <335801@nixpkgs.nixlore.dev>
References: <335801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335801/commits/2b139d3b1e99c2c5640f289345728acada409a35
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |   1 +
 .../services/networking/frr_exporter.nix      | 107 ++++++++++++++++++
 2 files changed, 108 insertions(+)
 create mode 100644 nixos/modules/services/networking/frr_exporter.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 6b83c0bab406..69cf420df3d8 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1030,6 +1030,7 @@
   ./services/networking/freeradius.nix
   ./services/networking/frp.nix
   ./services/networking/frr.nix
+  ./services/networking/frr_exporter.nix
   ./services/networking/gateone.nix
   ./services/networking/gdomap.nix
   ./services/networking/ghostunnel.nix
diff --git a/nixos/modules/services/networking/frr_exporter.nix b/nixos/modules/services/networking/frr_exporter.nix
new file mode 100644
index 000000000000..9e565f15d63c
--- /dev/null
+++ b/nixos/modules/services/networking/frr_exporter.nix
@@ -0,0 +1,107 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.services.frr_exporter;
+in
+{
+  options.services.frr_exporter = {
+    enable = lib.mkEnableOption "FRR Exporter";
+
+    package = lib.mkPackageOption pkgs "prometheus-frr-exporter" { };
+
+    port = lib.mkOption {
+      type = lib.types.port;
+      default = 9342;
+      description = "Port for FRR Exporter to run on";
+    };
+    openFirewall = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = "Open ports in the firewall for the exporter.";
+    };
+
+    collectors = lib.mkOption {
+      type = lib.types.submodule {
+        options = {
+          bfd = lib.mkOption {
+            type = lib.types.bool;
+            default = true;
+            description = "Enable the bfd collector";
+          };
+          bgp = lib.mkOption {
+            type = lib.types.bool;
+            default = true;
+            description = "Enable the bgp collector";
+          };
+          bgp6 = lib.mkOption {
+            type = lib.types.bool;
+            default = false;
+            description = "Enable the bgp6 collector";
+          };
+          bgpl2vpn = lib.mkOption {
+            type = lib.types.bool;
+            default = false;
+            description = "Enable the bgpl2vpn collector";
+          };
+          ospf = lib.mkOption {
+            type = lib.types.bool;
+            default = true;
+            description = "Enable the ospf collector";
+          };
+          pim = lib.mkOption {
+            type = lib.types.bool;
+            default = false;
+            description = "Enable the pim collector";
+          };
+          vrrp = lib.mkOption {
+            type = lib.types.bool;
+            default = false;
+            description = "Enable the vrrp collector";
+          };
+        };
+      };
+      description = "Collectors that should be enabled";
+      default = { };
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    users.groups.frrvty = { };
+
+    users.users.frr_exporter = {
+      description = "FRR exporter user";
+      isSystemUser = true;
+      group = "frrvty";
+    };
+
+    systemd.services.frr_exporter = {
+      wantedBy = [ "multi-user.target" ];
+      requires = [ "network.target" ];
+      after = [ "network.target" ];
+
+      serviceConfig = {
+        User = "frr_exporter";
+        Group = "frrvty";
+
+        ExecStart = ''
+          ${cfg.package}/bin/frr_exporter \
+            --web.listen-address=:${toString cfg.port} \
+            --${lib.optionalString (!cfg.collectors.bfd) "no-"}collector.bfd \
+            --${lib.optionalString (!cfg.collectors.bgp) "no-"}collector.bgp \
+            --${lib.optionalString (!cfg.collectors.bgp6) "no-"}collector.bgp6 \
+            --${lib.optionalString (!cfg.collectors.bgpl2vpn) "no-"}collector.bgpl2vpn \
+            --${lib.optionalString (!cfg.collectors.ospf) "no-"}collector.ospf \
+            --${lib.optionalString (!cfg.collectors.pim) "no-"}collector.pim \
+            --${lib.optionalString (!cfg.collectors.vrrp) "no-"}collector.vrrp
+        '';
+      };
+    };
+
+    networking.firewall.allowedTCPPorts = lib.mkIf (cfg.openFirewall) [ cfg.port ];
+  };
+}
