From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/prometheus-tuya-smartplug-exporter: init module
Date: Mon, 23 Jun 2025 11:14:04 +0000
Message-ID: <419226.patch.4a11fd63989f@nixpkgs.nixlore.dev>
In-Reply-To: <419226@nixpkgs.nixlore.dev>
References: <419226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419226/commits/4a11fd63989fa22e6be3db0d2145240856538163
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../monitoring/prometheus/exporters.nix       |  1 +
 .../prometheus/exporters/tuya-smartplug.nix   | 45 +++++++++++++++++++
 2 files changed, 46 insertions(+)
 create mode 100644 nixos/modules/services/monitoring/prometheus/exporters/tuya-smartplug.nix

diff --git a/nixos/modules/services/monitoring/prometheus/exporters.nix b/nixos/modules/services/monitoring/prometheus/exporters.nix
index a4fa24bdcd5a..a844354160b0 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters.nix
@@ -128,6 +128,7 @@ let
         "surfboard"
         "systemd"
         "tibber"
+        "tuya-smartplug"
         "unbound"
         "unpoller"
         "v2ray"
diff --git a/nixos/modules/services/monitoring/prometheus/exporters/tuya-smartplug.nix b/nixos/modules/services/monitoring/prometheus/exporters/tuya-smartplug.nix
new file mode 100644
index 000000000000..13bf87cbc323
--- /dev/null
+++ b/nixos/modules/services/monitoring/prometheus/exporters/tuya-smartplug.nix
@@ -0,0 +1,45 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.services.prometheus.exporters.tuya-smartplug;
+in
+{
+  port = 9999;
+  extraOpts = {
+    configFile = lib.mkOption {
+      type = lib.types.nullOr lib.types.path;
+      default = null;
+      description = ''
+        Path to the tuya-smartplug configuration file.
+      '';
+      example = lib.literalExpression "./config.yml";
+    };
+    logLevel = lib.mkOption {
+      type = lib.types.enum [
+        "debug"
+        "info"
+        "warn"
+        "error"
+      ];
+      default = "info";
+      description = ''
+        Detail level to log.
+      '';
+    };
+  };
+  serviceOpts = {
+    serviceConfig = {
+      ExecStart = ''
+        ${lib.getExe pkgs.prometheus-tuya-smartplug-exporter} \
+          --log.level=${cfg.logLevel} \
+          --web.listen-address ${cfg.listenAddress}:${toString cfg.port} \
+          --config.file="${lib.escapeShellArg cfg.configFile}"
+      '';
+    };
+  };
+}
