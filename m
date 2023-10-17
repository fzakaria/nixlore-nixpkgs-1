From: "Julian Jacobi" <julian.jacobi@wobcom.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/prometheus-snmp-exporter: add generator options
Date: Tue, 17 Oct 2023 10:47:04 +0000
Message-ID: <261613.patch.606ff6fdf60c@nixpkgs.nixlore.dev>
In-Reply-To: <261613@nixpkgs.nixlore.dev>
References: <261613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261613/commits/606ff6fdf60cfb39e45ee62f40b5160b7104d91a
X-GitHub-Login: JulianJacobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add following options
  - services.prometheus.exporters.snmp.generator.configuration
  - services.prometheus.exporters.snmp.generator.configurationPath
  - services.promethesu.exporters.snmp.generator.mibDirs

Allows users to use snmp-exporter's config file generator in nix build
process. When generator options set run generator at build time to
generate snmp-exporter config from generator config file and provided
directories containing the corresponding MIB files.
---
 .../monitoring/prometheus/exporters.nix       |  2 +-
 .../monitoring/prometheus/exporters/snmp.nix  | 81 ++++++++++++++++++-
 2 files changed, 79 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/monitoring/prometheus/exporters.nix b/nixos/modules/services/monitoring/prometheus/exporters.nix
index 305f235054be..aa10f3a0ff47 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters.nix
@@ -278,7 +278,7 @@ in
       '';
     } {
       assertion = cfg.snmp.enable -> (
-        (cfg.snmp.configurationPath == null) != (cfg.snmp.configuration == null)
+        ((cfg.snmp.configurationPath == null) != (cfg.snmp.configuration == null)) != ((cfg.snmp.generator.configurationPath == null) != (cfg.snmp.generator.configuration == null))
       );
       message = ''
         Please ensure you have either `services.prometheus.exporters.snmp.configuration'
diff --git a/nixos/modules/services/monitoring/prometheus/exporters/snmp.nix b/nixos/modules/services/monitoring/prometheus/exporters/snmp.nix
index edc6e4b5022a..bd96b7fdbf27 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters/snmp.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters/snmp.nix
@@ -12,7 +12,7 @@ in
       type = types.nullOr types.path;
       default = null;
       description = lib.mdDoc ''
-        Path to a snmp exporter configuration file. Mutually exclusive with 'configuration' option.
+        Path to a snmp exporter configuration file. Mutually exclusive with 'configuration', 'generator.configurationPath' and 'generator.configuration' options.
       '';
       example = literalExpression "./snmp.yml";
     };
@@ -21,7 +21,7 @@ in
       type = types.nullOr types.attrs;
       default = null;
       description = lib.mdDoc ''
-        Snmp exporter configuration as nix attribute set. Mutually exclusive with 'configurationPath' option.
+        Snmp exporter configuration as nix attribute set. Mutually exclusive with 'configurationPath' and 'generator.configuration' options.
       '';
       example = {
         "default" = {
@@ -33,6 +33,68 @@ in
       };
     };
 
+    generator = {
+      configurationPath = mkOption {
+        type = types.nullOr types.path;
+        default = null;
+        description = lib.mdDoc ''
+          Path to a snmp exporter configuration generator configuration. Mutually exclusive with 'configurationPath', 'configuration' and 'generator.configuration' options.
+        '';
+        example = literalExpression "./generator.yml";
+      };
+
+      configuration = mkOption {
+        type = types.nullOr types.attrs;
+        default = null;
+        description = lib.mdDoc ''
+          Snmp exporter configuration generator configuration as nix attribute set. Mutually exclusive with 'configurationPath', 'configuration' and 'generator.configurationPath' options.
+        '';
+        example = {
+          "modules" = {
+            "if_mib" = {
+              "walk" = [ "sysUpTime" "interfaces" "ifXTable" ];
+              "lookups" = [
+                {
+                  "source_indexes" = [ "ifIndex" ];
+                  "lookup" = "ifAlias";
+                }
+                {
+                  "source_indexes" = [ "ifIndex" ];
+                  "lookup" = "1.3.6.1.2.1.2.2.1.2";
+                }
+                {
+                  "source_indexes" = [ "ifIndex" ];
+                  "lookup" = "1.3.6.1.2.1.31.1.1.1.1";
+                }
+              ];
+              "overrides" = {
+                "ifAlias" = {
+                  "ignore" = true;
+                };
+                "ifDescr" = {
+                  "ignore" = true;
+                };
+                "ifName" = {
+                  "ignore" = true;
+                };
+                "ifType" = {
+                  "type" = "EnumAsInfo";
+                };
+              };
+            };
+          };
+        };
+      };
+
+      mibDirs = mkOption {
+        type = types.listOf types.path;
+        default = [];
+        description = lib.mdDoc ''
+          Snmp exporter configuration generator MIBs directories as list of paths.
+        '';
+      };
+    };
+
     logFormat = mkOption {
       type = types.enum ["logfmt" "json"];
       default = "logfmt";
@@ -50,9 +112,22 @@ in
     };
   };
   serviceOpts = let
+    generatorConfigFile = if cfg.generator.configurationPath != null
+                          then cfg.generator.configurationPath
+                          else "${pkgs.writeText "snmp-exporter-generator.yml" (builtins.toJSON cfg.generator.configuration)}";
+
+    generatedConfigFile = pkgs.runCommand "snmp.yml" { MIBDIRS = concatStringsSep ":" cfg.generator.mibDirs; } ''
+      ln -s ${generatorConfigFile} ./generator.yml
+      ${pkgs.prometheus-snmp-exporter.outPath}/bin/generator generate && mv snmp.yml $out
+    '';
+
     configFile = if cfg.configurationPath != null
                  then cfg.configurationPath
-                 else "${pkgs.writeText "snmp-exporter-conf.yml" (builtins.toJSON cfg.configuration)}";
+                 else (
+                   if cfg.configuration != null
+                   then "${pkgs.writeText "snmp-exporter-conf.yml" (builtins.toJSON cfg.configuration)}"
+                   else generatedConfigFile
+                 );
     in {
     serviceConfig = {
       ExecStart = ''
