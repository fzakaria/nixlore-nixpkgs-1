From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] nixos/adguard-exporter: Rewrite to fit other prometheus exporters
Date: Fri, 24 May 2024 13:44:36 +0000
Message-ID: <314291.patch.6d91642a9cdf@nixpkgs.nixlore.dev>
In-Reply-To: <314291@nixpkgs.nixlore.dev>
References: <314291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314291/commits/6d91642a9cdff0f91a540fecb3371345b9de8906
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 .../services/monitoring/adguard-exporter.nix  | 112 ------------------
 .../monitoring/prometheus/exporters.nix       |   1 +
 .../prometheus/exporters/adguard.nix          | 108 +++++++++++++++++
 3 files changed, 109 insertions(+), 112 deletions(-)
 delete mode 100644 nixos/modules/services/monitoring/adguard-exporter.nix
 create mode 100644 nixos/modules/services/monitoring/prometheus/exporters/adguard.nix

diff --git a/nixos/modules/services/monitoring/adguard-exporter.nix b/nixos/modules/services/monitoring/adguard-exporter.nix
deleted file mode 100644
index b3b87ae6dfa6..000000000000
--- a/nixos/modules/services/monitoring/adguard-exporter.nix
+++ /dev/null
@@ -1,112 +0,0 @@
-{ config, lib, pkgs, utils, ... }:
-
-with lib;
-let
-  cfg = config.services.adguard-exporter;
-in {
-  options.services.prometheus.adguard = {
-    enable = mkEnableOption "adguard-exporter";
-
-    interval = mkOption {
-      type = types.str;
-      default = "10s";
-      description = ''
-        Interval of time the exporter will fetch data from Adguard.
-      '';
-    };
-
-    protocol = mkOption {
-      type = types.enum [ "http" "https" ];
-      default = "http";
-      description = ''
-        Protocol to use to query Adguard (i.e. the http scheme, either http or https).
-      '';
-    };
-
-    hostname = mkOption {
-      type = types.str;
-      default = "localhost";
-      description = ''
-        Hostname of where Adguard is installed.
-      '';
-    };
-
-    username = mkOption {
-      type = types.str;
-      description = ''
-        Username to login to Adguard Home.
-      '';
-    };
-
-    passwordFile = mkOption {
-      type = types.nullOr types.path;
-      description = ''
-        File containing the password for the Adguard user.
-      '';
-    };
-
-    port = mkOption {
-      type = types.int;
-      default = 3000;
-      description = ''
-        Port to use to communicate with Adguard API.
-      '';
-    };
-
-    logLimit = mkOption {
-      type = types.int;
-      default = 1000;
-      description = ''
-        Limit for the return log data.
-      '';
-    };
-
-    exporterPort = mkOption {
-      type = types.int;
-      default = 9617;
-      description = ''
-        Port to be used for the exporter.
-      '';
-    };
-
-    extraArgs = mkOption {
-      type = types.listOf types.str;
-      default = [ ];
-      description = ''
-        Extra arguments passed to adguard-exporter.
-      '';
-    };
-  };
-
-  config = mkIf cfg.enable {
-    systemd.services.adguard-exporter = {
-      wantedBy = [ "multi-user.target" ];
-      after = [ "network.target" "network-online.target" ];
-      serviceConfig = let
-        args = [
-          "-interval ${cfg.interval}"
-          "-adguard_protocol ${cfg.protocol}"
-          "-adguard_hostname ${cfg.hostname}"
-          "-adguard_username ${cfg.username}"
-          "-adguard_password ${cfg.passwordFile}"
-          "-password_from_file=true"
-          "-adguard_port ${toString cfg.port}"
-          "-log_limit ${toString cfg.logLimit}"
-          "-server_port ${toString cfg.exporterPort}"
-        ] ++ cfg.extraArgs;
-      in {
-        ExecStart = ''
-          ${pkgs.adguard-exporter}/bin/adguard-exporter ${utils.escapeSystemdExecArgs args}
-        '';
-        Restart = "always";
-        PrivateTmp = true;
-        ProtectHome = true;
-        ProtectSystem = "full";
-        DevicePolicy = "closed";
-        NoNewPrivileges = true;
-        DynamicUser = true;
-        WorkingDirectory = "/tmp";
-      };
-    };
-  };
-}
diff --git a/nixos/modules/services/monitoring/prometheus/exporters.nix b/nixos/modules/services/monitoring/prometheus/exporters.nix
index 2dc12a221bf0..5975e36440a6 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters.nix
@@ -21,6 +21,7 @@ let
   #  `serviceOpts.script` or `serviceOpts.serviceConfig.ExecStart`
 
   exporterOpts = (genAttrs [
+    "adguard"
     "apcupsd"
     "artifactory"
     "bind"
diff --git a/nixos/modules/services/monitoring/prometheus/exporters/adguard.nix b/nixos/modules/services/monitoring/prometheus/exporters/adguard.nix
new file mode 100644
index 000000000000..714c29ed557f
--- /dev/null
+++ b/nixos/modules/services/monitoring/prometheus/exporters/adguard.nix
@@ -0,0 +1,108 @@
+{ config, lib, pkgs, utils, ... }:
+
+let
+  cfg = config.services.adguard-exporter;
+in
+{
+  port = 9899;
+
+  extraOpts = {
+    interval = lib.lib.mkOption {
+      type = lib.lib.types.str;
+      default = "10s";
+      description = ''
+        Interval of time the exporter will fetch data from Adguard.
+      '';
+    };
+
+    protocol = lib.mkOption {
+      type = lib.types.enum [ "http" "https" ];
+      default = "http";
+      description = ''
+        Protocol to use to query Adguard (i.e. the http scheme, either http or https).
+      '';
+    };
+
+    hostname = lib.mkOption {
+      type = lib.types.str;
+      default = "localhost";
+      description = ''
+        Hostname of where Adguard is installed.
+      '';
+    };
+
+    username = lib.mkOption {
+      type = lib.types.str;
+      description = ''
+        Username to login to Adguard Home.
+      '';
+    };
+
+    passwordFile = lib.mkOption {
+      type = lib.types.nullOr lib.types.path;
+      description = ''
+        File containing the password for the Adguard user.
+      '';
+    };
+
+    port = lib.mkOption {
+      type = lib.types.int;
+      default = 3000;
+      description = ''
+        Port to use to communicate with Adguard API.
+      '';
+    };
+
+    logLimit = lib.mkOption {
+      type = lib.types.int;
+      default = 1000;
+      description = ''
+        Limit for the return log data.
+      '';
+    };
+
+    exporterPort = lib.mkOption {
+      type = lib.types.int;
+      default = 9617;
+      description = ''
+        Port to be used for the exporter.
+      '';
+    };
+
+    extraArgs = lib.mkOption {
+      type = lib.types.listOf lib.types.str;
+      default = [ ];
+      description = ''
+        Extra arguments passed to adguard-exporter.
+      '';
+    };
+  };
+
+  serviceOpts = {
+    serviceConfig = let
+      args = [
+        "-interval ${cfg.interval}"
+        "-adguard_protocol ${cfg.protocol}"
+        "-adguard_hostname ${cfg.hostname}"
+        "-adguard_username ${cfg.username}"
+        "-adguard_password ${cfg.passwordFile}"
+        "-password_from_file=true"
+        "-adguard_port ${toString cfg.port}"
+        "-log_limit ${toString cfg.logLimit}"
+        "-server_port ${toString cfg.exporterPort}"
+      ] ++ cfg.extraArgs;
+    in {
+      ExecStart = ''
+        ${pkgs.adguard-exporter}/bin/adguard-exporter ${utils.escapeSystemdExecArgs args}
+      '';
+      Restart = "always";
+      PrivateTmp = true;
+      ProtectHome = true;
+      ProtectSystem = "full";
+      DevicePolicy = "closed";
+      NoNewPrivileges = true;
+      DynamicUser = true;
+      WorkingDirectory = "/tmp";
+    };
+  };
+}
