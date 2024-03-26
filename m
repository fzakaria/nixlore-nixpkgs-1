From: "Sebastian Wendel" <swendel@srx.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] added nixos module for the prometheus dnssec exporter
Date: Tue, 26 Mar 2024 15:43:38 +0000
Message-ID: <299230.patch.04a838d62e48@nixpkgs.nixlore.dev>
In-Reply-To: <299230@nixpkgs.nixlore.dev>
References: <299230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299230/commits/04a838d62e48c5f17e1a2de81f2a0dc5b082daff
X-GitHub-Login: SebastianWendel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../monitoring/prometheus/exporters.nix       |  1 +
 .../prometheus/exporters/dnssec.nix           | 98 +++++++++++++++++++
 2 files changed, 99 insertions(+)
 create mode 100644 nixos/modules/services/monitoring/prometheus/exporters/dnssec.nix

diff --git a/nixos/modules/services/monitoring/prometheus/exporters.nix b/nixos/modules/services/monitoring/prometheus/exporters.nix
index 8c5ec2992eda..ad9ec26d38f6 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters.nix
@@ -31,6 +31,7 @@ let
     "collectd"
     "dmarc"
     "dnsmasq"
+    "dnssec"
     "domain"
     "dovecot"
     "fastly"
diff --git a/nixos/modules/services/monitoring/prometheus/exporters/dnssec.nix b/nixos/modules/services/monitoring/prometheus/exporters/dnssec.nix
new file mode 100644
index 000000000000..1bfd3cda0e5d
--- /dev/null
+++ b/nixos/modules/services/monitoring/prometheus/exporters/dnssec.nix
@@ -0,0 +1,98 @@
+{ config, lib, pkgs, options }:
+with lib;
+let
+  cfg = config.services.prometheus.exporters.dnssec;
+  settingsFormat = pkgs.formats.toml { };
+  configFile = settingsFormat.generate "dnssec-checks.toml" cfg.configuration;
+in
+{
+  port = 9204;
+  extraOpts = {
+    configuration = mkOption {
+      type = types.nullOr types.attrs;
+      default = null;
+      description = lib.mdDoc ''
+        dnssec exporter configuration as nix attribute set.
+
+        See <https://github.com/chrj/prometheus-dnssec-exporter/blob/master/README.md>
+        for the description of the configuration file format.
+      '';
+      example = literalExpression ''
+        {
+          records = [
+            {
+              zone = "ietf.org";
+              record = "@";
+              type = "SOA";
+            }
+            {
+              zone = "verisigninc.com";
+              record = "@";
+              type = "SOA";
+            }
+          ];
+        }
+      '';
+    };
+
+    listenAddress = mkOption {
+      type = types.nullOr types.str;
+      default = null;
+      description = lib.mdDoc ''
+        Listen address as host IP and port definition.
+      '';
+      example = ":${cfg.port}";
+    };
+
+    resolvers = mkOption {
+      type = types.listOf types.str;
+      default = [ ];
+      description = lib.mdDoc ''
+        DNSSEC capable resolver to be used for the check.
+      '';
+      example = [ "0.0.0.0:53" ];
+    };
+
+    timeout = mkOption {
+      type = types.nullOr types.str;
+      default = null;
+      description = lib.mdDoc ''
+        DNS request timeout duration.
+      '';
+      example = "10s";
+    };
+
+    extraFlags = mkOption {
+      type = types.listOf types.str;
+      default = [ ];
+      description = lib.mdDoc ''
+        Extra commandline options when launching Prometheus.
+      '';
+    };
+  };
+
+  serviceOpts = {
+    serviceConfig =
+      let
+        startScript = pkgs.writeShellScriptBin "prometheus-dnssec-exporter-start" "${concatStringsSep " " ([
+      "${pkgs.prometheus-dnssec-exporter}/bin/prometheus-dnssec-exporter"
+    ]
+      ++ optionals (cfg.configuration != null) [
+      "-config ${configFile}"
+    ]
+      ++ optionals (cfg.listenAddress != null) [
+      "-listen-address ${escapeShellArg cfg.listenAddress}"
+    ]
+      ++ optionals (cfg.resolvers != null) [
+      "-resolvers ${escapeShellArg (concatStringsSep "," cfg.resolvers)}"
+    ]
+      ++ optionals (cfg.timeout != null) [
+      "-timeout ${escapeShellArg cfg.timeout}"
+    ]
+      ++ cfg.extraFlags)}";
+      in
+      {
+        ExecStart = "${startScript}/bin/prometheus-dnssec-exporter-start";
+      };
+  };
+}
