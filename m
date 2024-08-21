From: "Underknowledge" <Wagner.beccard+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/19] Create redfish.nix
Date: Wed, 21 Aug 2024 12:50:11 +0000
Message-ID: <336321.patch.102490e5a325@nixpkgs.nixlore.dev>
In-Reply-To: <336321@nixpkgs.nixlore.dev>
References: <336321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336321/commits/102490e5a325f8f517028cb0818c82a60f59bfda
X-GitHub-Login: Underknowledge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../prometheus/exporters/redfish.nix          | 73 +++++++++++++++++++
 1 file changed, 73 insertions(+)
 create mode 100644 nixos/modules/services/monitoring/prometheus/exporters/redfish.nix

diff --git a/nixos/modules/services/monitoring/prometheus/exporters/redfish.nix b/nixos/modules/services/monitoring/prometheus/exporters/redfish.nix
new file mode 100644
index 000000000000..1bffae372ddb
--- /dev/null
+++ b/nixos/modules/services/monitoring/prometheus/exporters/redfish.nix
@@ -0,0 +1,73 @@
+{ config, lib, pkgs, options, ... }:
+
+let
+  cfg = config.services.prometheus.exporters.redfish;
+
+
+  inherit (lib)
+    mkOption
+    types
+    mkPackageOption
+    optionalString
+    concatStringsSep
+    optionalAttrs
+    ;
+
+  settingsFormat = pkgs.formats.yaml {};
+  configFile = settingsFormat.generate "redfish-config.yml" cfg.settings;
+in
+{
+  port = 9610;
+
+  extraOpts = {
+
+    settings = mkOption {
+      type = settingsFormat.type;
+      default = {};
+      description = ''
+        Configuration for redfish_exporter, see
+        <https://github.com/jenningsloy318/redfish_exporter>
+        for supported values.
+      '';
+    };
+    
+    loglevel = mkOption {
+      type = types.enum [ "debug" "info" "warn" "error" "fatal" ];
+      default = "info";
+      description = ''
+        Only log messages with the given severity or above. Valid levels: [debug, info, warn, error, fatal].
+      '';
+    };
+    logformat = mkOption {
+      type = types.str;
+      default = "logger:stderr";
+      description = ''
+        Set the log target and format. Example: "logger:syslog?appname=bob&local=7" or "logger:stdout?json=true"
+      '';
+    };
+
+    webConfigFile = mkOption {
+      type = with types; nullOr path;
+      default = null;
+      example = "/var/lib/redfish-exporter/webConfigFile.conf";
+      description = ''
+        [EXPERIMENTAL] Path to configuration file that can enable TLS or authentication.
+      '';
+    };
+  };
+
+
+  serviceOpts = {
+    serviceConfig = {
+      ExecStart = ''
+        ${pkgs.prometheus-redfish-exporter}/bin/redfish_exporter \
+          --config.file="${configFile}" \
+          --web.listen-address=${cfg.listenAddress}:${toString cfg.port} \
+          --log.level=${cfg.loglevel} \
+          --log.format="${cfg.logformat}" \
+          ${optionalString (cfg.webConfigFile != null) "--web.config.file=${cfg.webConfigFile}"} \
+          ${concatStringsSep " \\\n  " cfg.extraFlags}
+      '';
+    };
+  };
+}
