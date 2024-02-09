From: "Louis Orleans" <louis@orleans.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] scrutiny-collector: add service config options
Date: Fri, 09 Feb 2024 21:21:32 +0000
Message-ID: <287582.patch.14f82f081fba@nixpkgs.nixlore.dev>
In-Reply-To: <287582@nixpkgs.nixlore.dev>
References: <287582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287582/commits/14f82f081fba691059b3be738482b5adb88a7d97
X-GitHub-Login: dudeofawesome
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2405.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 .../monitoring/scrutiny-collector.nix         | 126 ++++++++++++++++++
 3 files changed, 129 insertions(+)
 create mode 100644 nixos/modules/services/monitoring/scrutiny-collector.nix

diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
index bbe59b002003..7cd808d186b9 100644
--- a/nixos/doc/manual/release-notes/rl-2405.section.md
+++ b/nixos/doc/manual/release-notes/rl-2405.section.md
@@ -67,6 +67,8 @@ The pre-existing [services.ankisyncd](#opt-services.ankisyncd.enable) has been m
 
 - [TigerBeetle](https://tigerbeetle.com/), a distributed financial accounting database designed for mission critical safety and performance. Available as [services.tigerbeetle](#opt-services.tigerbeetle.enable).
 
+- [scrutiny-collector](https://github.com/AnalogJ/scrutiny), the collector for Scrutiny, a tool for hard drive S.M.A.R.T monitoring, historical trends & real world failure thresholds.
+
 - [Clevis](https://github.com/latchset/clevis), a pluggable framework for automated decryption, used to unlock encrypted devices in initrd. Available as [boot.initrd.clevis.enable](#opt-boot.initrd.clevis.enable).
 
 - [TuxClocker](https://github.com/Lurkki14/tuxclocker), a hardware control and monitoring program. Available as [programs.tuxclocker](#opt-programs.tuxclocker.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 72b6d42591da..4e5798fcb45d 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -840,6 +840,7 @@
   ./services/monitoring/riemann.nix
   ./services/monitoring/rustdesk-server.nix
   ./services/monitoring/scollector.nix
+  ./services/monitoring/scrutiny-collector.nix
   ./services/monitoring/smartd.nix
   ./services/monitoring/snmpd.nix
   ./services/monitoring/statsd.nix
diff --git a/nixos/modules/services/monitoring/scrutiny-collector.nix b/nixos/modules/services/monitoring/scrutiny-collector.nix
new file mode 100644
index 000000000000..8f51f0cf52c8
--- /dev/null
+++ b/nixos/modules/services/monitoring/scrutiny-collector.nix
@@ -0,0 +1,126 @@
+{ config, lib, pkgs, ... }:
+
+let
+  inherit (lib) mkEnableOption mkIf mkOption mkPackageOption types mdDoc;
+
+  cfg = config.services.scrutiny-collector;
+in
+{
+  options.services.scrutiny-collector = {
+    enable = mkEnableOption "scrutiny-collector";
+
+    package = mkPackageOption pkgs "scrutiny-collector" { };
+
+    config-path = mkOption {
+      type = types.nullOr types.path;
+      default = null;
+      description = "Specify the path to the devices file";
+    };
+
+    configuration = mkOption {
+      type = types.nullOr (pkgs.formats.yaml { }).type;
+      default = null;
+      description = "Specify the configuration for the Scrutiny collector in Nix.";
+    };
+
+    api-endpoint = mkOption {
+      type = types.str;
+      default = "http://localhost:8080";
+      description = "The api server endpoint";
+    };
+
+    log-file = mkOption {
+      type = types.nullOr types.path;
+      default = null;
+      description = "Path to file for logging. Leave empty to use STDOUT";
+    };
+
+    debug = mkEnableOption "debug logging";
+
+    host-id = mkOption {
+      type = types.str;
+      default = config.networking.hostName;
+      defaultText = lib.literalExpression "config.networking.hostName";
+      description = "Host identifier/label, used for grouping devices";
+    };
+
+    calendar = mkOption {
+      type = types.str;
+      default = "*-*-* 00:00:00";
+      description = ''
+        Configured when to run the service systemd unit (DayOfWeek Year-Month-Day Hour:Minute:Second).
+      '';
+    };
+
+    user = mkOption {
+      type = types.str;
+      default = "scrutiny-collector";
+      description = "User under which the scrutiny collector service runs.";
+    };
+
+    group = mkOption {
+      type = types.str;
+      default = "scrutiny-collector";
+      description = "Group under which the scrutiny collector service runs.";
+    };
+  };
+
+  config = mkIf cfg.enable
+    (
+      let
+        configFile =
+          if cfg.configuration != null then
+            (pkgs.writeTextFile {
+              name = "collector.yaml";
+              text = (lib.generators.toYAML { } cfg.configuration);
+            })
+          else null;
+        createUser = cfg.user == "scrutiny-collector";
+      in
+      {
+        environment.systemPackages = [ cfg.package ];
+
+        users.groups.${cfg.group} = lib.mkIf createUser { };
+        users.users.${cfg.user} = lib.mkIf createUser {
+          description = "Scrutiny Collector Service User";
+          createHome = false;
+          isSystemUser = true;
+          group = cfg.group;
+        };
+        users.users.${cfg.user}.extraGroups = [ "disk" ];
+
+        systemd = {
+          timers.scrutiny-collector = {
+            description = "Scrutiny Collector";
+            wantedBy = [ "timers.target" ];
+
+            timerConfig = {
+              OnCalendar = cfg.calendar;
+              AccuracySec = "5m";
+              Unit = "scrutiny-collector.service";
+            };
+          };
+
+          services.scrutiny-collector = {
+            description = "Scrutiny Collector";
+
+            serviceConfig =
+              let
+                args = lib.cli.toGNUCommandLineShell { } {
+                  inherit (cfg) api-endpoint log-file debug host-id;
+                  config = if cfg.config-path != null then cfg.config-path else configFile;
+                };
+              in
+              {
+                ExecStart = "${lib.getExe cfg.package} run ${args}";
+                User = cfg.user;
+                PrivateTmp = true;
+                ProtectHome = true;
+                ProtectSystem = "full";
+                NoNewPrivileges = true;
+              };
+          };
+        };
+      }
+    );
+}
