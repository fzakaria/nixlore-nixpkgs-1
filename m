From: "Elian Doran" <contact@eliandoran.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/librenms-agent: init
Date: Fri, 01 Dec 2023 11:35:53 +0000
Message-ID: <271427.patch.43e74cc1898f@nixpkgs.nixlore.dev>
In-Reply-To: <271427@nixpkgs.nixlore.dev>
References: <271427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271427/commits/43e74cc1898f7208c69d2f6f61bdeb78f271f289
X-GitHub-Login: eliandoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |  1 +
 .../services/monitoring/librenms-agent.nix    | 62 +++++++++++++++++++
 pkgs/by-name/li/librenms-agent/package.nix    |  1 +
 3 files changed, 64 insertions(+)
 create mode 100644 nixos/modules/services/monitoring/librenms-agent.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 65047bdd110a..c0101f608139 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -807,6 +807,7 @@
   ./services/monitoring/karma.nix
   ./services/monitoring/kthxbye.nix
   ./services/monitoring/librenms.nix
+  ./services/monitoring/librenms-agent.nix
   ./services/monitoring/loki.nix
   ./services/monitoring/longview.nix
   ./services/monitoring/mackerel-agent.nix
diff --git a/nixos/modules/services/monitoring/librenms-agent.nix b/nixos/modules/services/monitoring/librenms-agent.nix
new file mode 100644
index 000000000000..5091e9f2c473
--- /dev/null
+++ b/nixos/modules/services/monitoring/librenms-agent.nix
@@ -0,0 +1,62 @@
+{ pkgs, config, lib, ... }:
+
+let
+  cfg = config.services.librenms-agent;
+in {
+  options.services.librenms-agent = {
+    enable = lib.mkEnableOption "LibreNMS agent";
+
+    package = lib.mkPackageOption pkgs "librenms-agent" {};
+
+    port = lib.mkOption {
+      type = lib.types.port;
+      default = 6556;
+      description = lib.mdDoc "Port where the LibreNMS Agent will listen.";
+    };
+
+    openFirewall = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = lib.mdDoc ''
+        Open port for LibreNMS Agent.
+      '';
+    };
+
+    ipAddressAllow = lib.mkOption {
+      example = [ "192.168.1.0/24" ];
+      type = lib.types.listOf lib.types.str;
+      description = ''
+        Allows access to the LibreNMS Agent only for the given addresses.
+      '';
+    };
+
+  };
+
+  config = lib.mkIf cfg.enable {
+    systemd.sockets.librenms-agent = {
+      description = "Check_MK LibreNMS Agent Socket";
+      wantedBy = [ "sockets.target" ];
+      socketConfig = {
+        ListenStream = toString cfg.port;
+        Accept = "yes";
+      };
+    };
+
+    systemd.services."librenms-agent@" = {
+      description = "Check_MK LibreNMS Agent Service";
+      after = [ "network.target" "librenms-agent.socket" ];
+      requires = [ "librenms-agent.socket" ];
+      serviceConfig = {
+        ExecStart = lib.getExe cfg.package;
+        StandardOutput = "socket";
+        IPAddressDeny = "any";
+        IPAddressAllow = cfg.ipAddressAllow;
+      };
+    };
+
+    networking.firewall.allowedTCPPorts = lib.mkIf cfg.openFirewall [ cfg.port ];
+  };
+
+  meta.maintainers = [ lib.maintainers.eliandoran ];
+
+}
diff --git a/pkgs/by-name/li/librenms-agent/package.nix b/pkgs/by-name/li/librenms-agent/package.nix
index 7ea0cca64bfa..05c1aba38cb9 100644
--- a/pkgs/by-name/li/librenms-agent/package.nix
+++ b/pkgs/by-name/li/librenms-agent/package.nix
@@ -26,5 +26,6 @@ stdenv.mkDerivation {
     license = licenses.gpl2Plus;
     maintainers = with maintainers; [ eliandoran ];
     platforms = platforms.linux;
+    mainProgram = "check_mk_agent";
   };
 }
