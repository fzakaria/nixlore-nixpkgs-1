From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] nixos/adguard-exporter: init module
Date: Fri, 24 May 2024 13:44:33 +0000
Message-ID: <314291.patch.e728fb1b0c69@nixpkgs.nixlore.dev>
In-Reply-To: <314291@nixpkgs.nixlore.dev>
References: <314291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314291/commits/e728fb1b0c69df828cc0e4515f2d829c12f084ee
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 nixos/modules/module-list.nix                 |   1 +
 .../services/monitoring/adguard-exporter.nix  | 117 ++++++++++++++++++
 2 files changed, 118 insertions(+)
 create mode 100644 nixos/modules/services/monitoring/adguard-exporter.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index f446fa13ea26..674b1d2ef0fa 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -829,6 +829,7 @@
   ./services/misc/xmrig.nix
   ./services/misc/zoneminder.nix
   ./services/misc/zookeeper.nix
+  ./services/monitoring/adguard-exporter.nix
   ./services/monitoring/alerta.nix
   ./services/monitoring/apcupsd.nix
   ./services/monitoring/arbtt.nix
diff --git a/nixos/modules/services/monitoring/adguard-exporter.nix b/nixos/modules/services/monitoring/adguard-exporter.nix
new file mode 100644
index 000000000000..8bf10c155d91
--- /dev/null
+++ b/nixos/modules/services/monitoring/adguard-exporter.nix
@@ -0,0 +1,117 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+let
+  cfg = config.services.adguard-exporter;
+in {
+  options.services.prometheus.adguard = {
+    enable = mkEnableOption "adguard-exporter";
+
+    interval = mkOption {
+      type = types.str;
+      default = "10s";
+      description = ''
+        Interval of time the exporter will fetch data from Adguard.
+      '';
+    };
+
+    protocol = mkOption {
+      type = types.enum [ "http" "https" ];
+      default = "http";
+      description = ''
+        Protocol to use to query Adguard (i.e. the http scheme, either http or https).
+      '';
+    };
+
+    hostname = mkOption {
+      type = types.str;
+      default = "localhost";
+      description = ''
+        Hostname of where Adguard is installed.
+      '';
+    };
+
+    username = mkOption {
+      type = types.str;
+      description = ''
+        Username to login to Adguard Home.
+      '';
+    };
+
+    passwordFile = mkOption {
+      type = types.nullOr types.path;
+      description = ''
+        File containing the password for the Adguard user.
+      '';
+    };
+
+    port = mkOption {
+      type = types.int;
+      default = 3000;
+      description = ''
+        Port to use to communicate with Adguard API.
+      '';
+    };
+
+    logLimit = mkOption {
+      type = types.int;
+      default = 1000;
+      description = ''
+        Limit for the return log data.
+      '';
+    };
+
+    exporterPort = mkOption {
+      type = types.int;
+      default = 9617;
+      description = ''
+        Port to be used for the exporter.
+      '';
+    };
+
+    extraArgs = mkOption {
+      type = types.listOf types.str;
+      default = [ ];
+      description = ''
+        Extra arguments passed to adguard-exporter.
+      '';
+    };
+  };
+
+  config = mkIf cfg.enable {
+    users.groups.adguard-exporter = { };
+    users.users.adguard-exporter = {
+      description = "adguard-exporter Service User";
+      group = "adguard-exporter";
+      isSystemUser = true;
+    };
+
+    systemd.services.adguard-exporter = {
+      wantedBy = [ "multi-user.target" ];
+      after = [ "network.target" "network-online.target" ];
+      serviceConfig = let
+        args = lib.concatStringsSep " " ([
+          "-interval ${cfg.interval}"
+          "-adguard_protocol ${cfg.protocol}"
+          "-adguard_hostname ${cfg.hostname}"
+          "-adguard_username ${cfg.username}"
+          "-adguard_password ${cfg.passwordFile}"
+          "-password_from_file=true"
+          "-adguard_port ${toString cfg.port}"
+          "-log_limit ${toString cfg.logLimit}"
+          "-server_port ${toString cfg.exporterPort}"
+        ] ++ cfg.extraArgs);
+      in {
+        ExecStart = "${pkgs.adguard-exporter}/bin/adguard-exporter ${args}";
+        Restart = "always";
+        PrivateTmp = true;
+        ProtectHome = true;
+        ProtectSystem = "full";
+        DevicePolicy = "closed";
+        NoNewPrivileges = true;
+        DynamicUser = true;
+        WorkingDirectory = "/tmp";
+      };
+    };
+  };
+}
