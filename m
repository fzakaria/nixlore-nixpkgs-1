From: "Elian Doran" <contact@eliandoran.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/librenms-agent: init
Date: Mon, 30 Jun 2025 12:13:48 +0000
Message-ID: <421228.patch.d2ba22800f44@nixpkgs.nixlore.dev>
In-Reply-To: <421228@nixpkgs.nixlore.dev>
References: <421228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421228/commits/d2ba22800f441f1db352324dcfdfc6e29e114a28
X-GitHub-Login: Nebucatnetzer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2511.section.md   |  2 +
 nixos/modules/module-list.nix                 |  1 +
 .../services/monitoring/librenms-agent.nix    | 84 +++++++++++++++++++
 3 files changed, 87 insertions(+)
 create mode 100644 nixos/modules/services/monitoring/librenms-agent.nix

diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
index 87bb02820f9f..5547c62c06da 100644
--- a/nixos/doc/manual/release-notes/rl-2511.section.md
+++ b/nixos/doc/manual/release-notes/rl-2511.section.md
@@ -192,6 +192,8 @@
 
 - [nixbit](https://github.com/pbek/nixbit), a GUI application for updating your NixOS system from a Nix Flakes Git repository. Available as [programs.nixbit](#opt-programs.nixbit.enable).
 
+- [librenms-agent](https://github.com/librenms/librenms-agent), the agent for the monitoring tool LibreNMS. Available as [services.librenms-agent](#opt-services.librenms-agent.enable).
+
 ## Backward Incompatibilities {#sec-release-25.11-incompatibilities}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index de5978a41e78..7c627ed74ef3 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1005,6 +1005,7 @@
   ./services/monitoring/kapacitor.nix
   ./services/monitoring/karma.nix
   ./services/monitoring/kthxbye.nix
+  ./services/monitoring/librenms-agent.nix
   ./services/monitoring/librenms.nix
   ./services/monitoring/loki.nix
   ./services/monitoring/longview.nix
diff --git a/nixos/modules/services/monitoring/librenms-agent.nix b/nixos/modules/services/monitoring/librenms-agent.nix
new file mode 100644
index 000000000000..1434a70ef8cc
--- /dev/null
+++ b/nixos/modules/services/monitoring/librenms-agent.nix
@@ -0,0 +1,84 @@
+{
+  pkgs,
+  config,
+  lib,
+  ...
+}:
+
+let
+  cfg = config.services.librenms-agent;
+in
+{
+  options.services.librenms-agent = {
+    enable = lib.mkEnableOption "LibreNMS agent";
+
+    package = lib.mkPackageOption pkgs "librenms-agent" { };
+
+    extraPackages = lib.mkOption {
+      type = lib.types.listOf lib.types.package;
+      default = [ ];
+      description = "Extra packages to add to the services' path.";
+    };
+
+    port = lib.mkOption {
+      type = lib.types.port;
+      default = 6556;
+      description = "Port where the LibreNMS Agent will listen.";
+    };
+
+    openFirewall = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = ''
+        Open port for LibreNMS Agent.
+      '';
+    };
+
+    ipAddressAllow = lib.mkOption {
+      type = lib.types.listOf lib.types.str;
+      example = [ "192.168.1.0/24" ];
+      # Setting a secure and reasonable default is not possible
+      description = ''
+        Allows access to the LibreNMS Agent only for the given addresses.
+        An empty list will allow all.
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
+      after = [
+        "network.target"
+        "librenms-agent.socket"
+      ];
+      path = cfg.extraPackages;
+      requires = [ "librenms-agent.socket" ];
+      serviceConfig = lib.mkMerge [
+        {
+          ExecStart = lib.getExe cfg.package;
+          StandardOutput = "socket";
+        }
+        (lib.mkIf (cfg.ipAddressAllow != [ ]) {
+          IPAddressDeny = "any";
+          IPAddressAllow = cfg.ipAddressAllow;
+        })
+      ];
+    };
+
+    networking.firewall.allowedTCPPorts = lib.mkIf cfg.openFirewall [ cfg.port ];
+  };
+
+  meta.maintainers = [ lib.maintainers.Nebucatnetzer ];
+
+}
