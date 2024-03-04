From: "Nuno Alves" <nuno.alves02@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/arpwatch: create new service
Date: Mon, 04 Mar 2024 19:34:03 +0000
Message-ID: <293311.patch.21c9913cf8ef@nixpkgs.nixlore.dev>
In-Reply-To: <293311@nixpkgs.nixlore.dev>
References: <293311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293311/commits/21c9913cf8efc6e7c61754b531d8f2c3f8e35859
X-GitHub-Login: nalves599
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2405.section.md   |   2 +
 .../modules/services/networking/arpwatch.nix  | 160 ++++++++++++++++++
 2 files changed, 162 insertions(+)
 create mode 100644 nixos/modules/services/networking/arpwatch.nix

diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
index a8c735aefecc..bfd14b6f5c85 100644
--- a/nixos/doc/manual/release-notes/rl-2405.section.md
+++ b/nixos/doc/manual/release-notes/rl-2405.section.md
@@ -58,6 +58,8 @@ In addition to numerous new and upgraded packages, this release has the followin
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
+- [arpwatch](https://salsa.debian.org/pkg-security-team/arpwatch), maintains a database of Ethernet MAC addresses seen on the network, with their associated IP pairs. Alerts the system administrator via e-mail if any change happens, such as new station/activity, flip-flops, changed and re-used old addresses.
+
 - [Handheld Daemon](https://github.com/hhd-dev/hhd), support for gaming handhelds like the Legion Go, ROG Ally, and GPD Win. Available as [services.handheld-daemon](#opt-services.handheld-daemon.enable).
 
 - [Guix](https://guix.gnu.org), a functional package manager inspired by Nix. Available as [services.guix](#opt-services.guix.enable).
diff --git a/nixos/modules/services/networking/arpwatch.nix b/nixos/modules/services/networking/arpwatch.nix
new file mode 100644
index 000000000000..661e1312f7f9
--- /dev/null
+++ b/nixos/modules/services/networking/arpwatch.nix
@@ -0,0 +1,160 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.services.arpwatch;
+
+  interfaces = filterAttrs (_: v: v.enable) cfg.interfaces;
+  defaultUser = "arpwatch";
+  defaultGroup = "arpwatch";
+  capabilities = [ "CAP_NET_RAW" ];
+
+  interfaceOptions = { config, name, ... }: {
+    options = {
+      enable = mkOption {
+        type = types.bool;
+        description = lib.mdDoc "Whether to enable arpwatch instance.";
+        default = cfg.enable;
+      };
+
+      package = mkOption {
+        type = types.package;
+        description = lib.mdDoc "arpwatch package.";
+        default = cfg.package;
+      };
+
+      interface = mkOption {
+        type = types.str;
+        description = lib.mdDoc "Name of the interface to watch.";
+        default = name;
+      };
+
+      datafile = mkOption {
+        type = types.path;
+        description = lib.mdDoc "Path to the datafile.";
+        default = cfg.stateDir + "/arpwatch.${config.interface}.dat";
+      };
+
+      targetEmail = mkOption {
+        type = types.nullOr types.str;
+        description = lib.mdDoc "Target address to send the email reports.";
+        default = cfg.targetEmail;
+      };
+
+      fromEmail = mkOption {
+        type = types.nullOr types.str;
+        description = lib.mdDoc "From address to send the email reports.";
+        default = cfg.fromEmail;
+      };
+
+      flags = mkOption {
+        type = types.listOf types.str;
+        description = lib.mdDoc "Arguments to use for executing arpwatch.";
+        default = [
+          "-i '${config.interface}'"
+          "-f '${config.datafile}'"
+          (optionalString (config.targetEmail != null) "-w '${config.targetEmail}'")
+          (optionalString (config.fromEmail != null) "-W '${config.fromEmail}'")
+        ] ++ config.extraFlags;
+      };
+
+      extraFlags = mkOption {
+        type = types.listOf types.str;
+        description = lib.mdDoc "Extra arguments to use for executing arpwatch.";
+        default = cfg.extraFlags;
+      };
+    };
+  };
+
+in
+{
+  options.services.arpwatch = {
+    enable = mkEnableOption (lib.mdDoc "Arpwatch, keep track of ethernet/ip address pairings");
+
+    package = mkPackageOption pkgs "arpwatch" { };
+
+    interfaces = mkOption {
+      type = types.attrsOf (types.submodule interfaceOptions);
+      description = lib.mdDoc "Set of interfaces to monitor.";
+      default = { };
+    };
+
+    user = mkOption {
+      type = types.str;
+      description = lib.mdDoc "The user to run arpwatch as.";
+      default = "arpwatch";
+    };
+
+    group = mkOption {
+      type = types.str;
+      description = lib.mdDoc "The group to run arpwatch under.";
+      default = "arpwatch";
+    };
+
+    stateDir = mkOption {
+      type = types.path;
+      description = lib.mdDoc "The path to the arpwatch state directory.";
+      default = "/var/lib/arpwatch";
+    };
+
+    targetEmail = mkOption {
+      type = types.nullOr types.str;
+      description = lib.mdDoc "Target address to send the email reports.";
+      default = null;
+    };
+
+    fromEmail = mkOption {
+      type = types.nullOr types.str;
+      description = lib.mdDoc "From address to send the email reports.";
+      default = "arpwatch@${config.networking.fqdn}";
+    };
+
+    extraFlags = mkOption {
+      type = types.listOf types.str;
+      description = lib.mdDoc "Global extra arguments to use for executing arpwatch.";
+      default = [ "-N" "-p" ];
+    };
+  };
+
+  config = mkIf cfg.enable {
+    systemd.services = mapAttrs'
+      (n: v: {
+        name = "arpwatch-${v.interface}";
+        value = {
+          description = "Watch ARP on interface ${v.interface}";
+          after = [ "network.target" ];
+          serviceConfig = {
+            Type = "forking";
+            User = cfg.user;
+            Group = cfg.group;
+            WorkingDirectory = cfg.stateDir;
+            ExecStartPre = "${pkgs.coreutils}/bin/touch ${v.datafile}";
+            ExecStart = "${pkgs.arpwatch}/bin/arpwatch " + (concatStringsSep " " v.flags);
+            Restart = "on-failure";
+            RestartSec = 15;
+            AmbientCapabilities = capabilities;
+            CapabilityBoundingSet = capabilities;
+          };
+        };
+      })
+      interfaces;
+
+    systemd.tmpfiles.rules = [ "d '${cfg.stateDir}' 0750 ${cfg.user} ${cfg.group} - -" ];
+
+    users.users = mkIf (cfg.user == defaultUser) {
+      arpwatch = {
+        home = "${cfg.stateDir}";
+        isSystemUser = true;
+        group = cfg.group;
+      };
+    };
+    users.groups = mkIf (cfg.group == defaultGroup) {
+      arpwatch = { };
+    };
+  };
+
+  meta.maintainers = with lib.maintainers; [ nalves599 ];
+}
+
+
