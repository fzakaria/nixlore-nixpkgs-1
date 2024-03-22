From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/prometheus: abbility to add downstream exporters
Date: Fri, 22 Mar 2024 21:23:20 +0000
Message-ID: <298171.patch.67d346966d93@nixpkgs.nixlore.dev>
In-Reply-To: <298171@nixpkgs.nixlore.dev>
References: <298171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298171/commits/67d346966d939da58f4412b432a606fc1a7ca42a
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/redirects.json               |   3 +
 .../monitoring/prometheus/exporters.md        |  17 ++
 .../monitoring/prometheus/exporters.nix       | 182 +-------------
 .../prometheus/mk-downstream-exporter.nix     |  16 ++
 .../monitoring/prometheus/mk-exporter.nix     | 229 ++++++++++++++++++
 5 files changed, 267 insertions(+), 180 deletions(-)
 create mode 100644 nixos/modules/services/monitoring/prometheus/mk-downstream-exporter.nix
 create mode 100644 nixos/modules/services/monitoring/prometheus/mk-exporter.nix

diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
index be29c7ca049a..af274b55e86d 100644
--- a/nixos/doc/manual/redirects.json
+++ b/nixos/doc/manual/redirects.json
@@ -971,6 +971,9 @@
   "module-services-prometheus-exporters-update-exporter-module": [
     "index.html#module-services-prometheus-exporters-update-exporter-module"
   ],
+  "module-services-prometheus-exporters-downstream-exporter": [
+    "index.html#module-services-prometheus-exporters-downstream-exporter"
+  ],
   "module-services-parsedmarc": [
     "index.html#module-services-parsedmarc"
   ],
diff --git a/nixos/modules/services/monitoring/prometheus/exporters.md b/nixos/modules/services/monitoring/prometheus/exporters.md
index 23464b9d315e..c7154b0c4597 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters.md
+++ b/nixos/modules/services/monitoring/prometheus/exporters.md
@@ -178,3 +178,20 @@ in
   ];
 }
 ```
+
+## Adding a downstream exporter {#module-services-prometheus-exporters-downstream-exporter}
+
+First create the exporter file, `EXPORTER-exporter.nix` as you would with an upstream exporter
+
+Then create a module that imports the exporter
+
+```nix
+{ modulesPath, ... }: {
+  imports = [
+    (import "${modulesPath}/services/monitoring/prometheus/mk-downstream-exporter.nix" {
+      name = "EXPORTER";
+      file = ./EXPORTER-exporter.nix;
+    })
+  ];
+}
+```
diff --git a/nixos/modules/services/monitoring/prometheus/exporters.nix b/nixos/modules/services/monitoring/prometheus/exporters.nix
index 2adc59eefbef..f534928c5924 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters.nix
@@ -7,6 +7,8 @@
   ...
 }:
 
+with (import ./mk-exporter.nix config.networking.nftables.enable lib pkgs);
+
 let
   inherit (lib)
     concatStrings
@@ -187,110 +189,6 @@ let
       }
     );
 
-  mkExporterOpts = (
-    { name, port }:
-    {
-      enable = mkEnableOption "the prometheus ${name} exporter";
-      port = mkOption {
-        type = types.port;
-        default = port;
-        description = ''
-          Port to listen on.
-        '';
-      };
-      listenAddress = mkOption {
-        type = types.str;
-        default = "0.0.0.0";
-        description = ''
-          Address to listen on.
-        '';
-      };
-      extraFlags = mkOption {
-        type = types.listOf types.str;
-        default = [ ];
-        description = ''
-          Extra commandline options to pass to the ${name} exporter.
-        '';
-      };
-      openFirewall = mkOption {
-        type = types.bool;
-        default = false;
-        description = ''
-          Open port in firewall for incoming connections.
-        '';
-      };
-      firewallFilter = mkOption {
-        type = types.nullOr types.str;
-        default = null;
-        example = literalExpression ''
-          "-i eth0 -p tcp -m tcp --dport ${toString port}"
-        '';
-        description = ''
-          Specify a filter for iptables to use when
-          {option}`services.prometheus.exporters.${name}.openFirewall`
-          is true. It is used as `ip46tables -I nixos-fw firewallFilter -j nixos-fw-accept`.
-        '';
-      };
-      firewallRules = mkOption {
-        type = types.nullOr types.lines;
-        default = null;
-        example = literalExpression ''
-          iifname "eth0" tcp dport ${toString port} counter accept
-        '';
-        description = ''
-          Specify rules for nftables to add to the input chain
-          when {option}`services.prometheus.exporters.${name}.openFirewall` is true.
-        '';
-      };
-      user = mkOption {
-        type = types.str;
-        default = "${name}-exporter";
-        description = ''
-          User name under which the ${name} exporter shall be run.
-        '';
-      };
-      group = mkOption {
-        type = types.str;
-        default = "${name}-exporter";
-        description = ''
-          Group under which the ${name} exporter shall be run.
-        '';
-      };
-    }
-  );
-
-  mkSubModule =
-    {
-      name,
-      port,
-      extraOpts,
-      imports,
-    }:
-    {
-      ${name} = mkOption {
-        type = types.submodule [
-          {
-            inherit imports;
-            options = (
-              mkExporterOpts {
-                inherit name port;
-              }
-              // extraOpts
-            );
-          }
-          (
-            { config, ... }:
-            mkIf config.openFirewall {
-              firewallFilter = mkDefault "-p tcp -m tcp --dport ${toString config.port}";
-              firewallRules = mkDefault ''tcp dport ${toString config.port} accept comment "${name}-exporter"'';
-            }
-          )
-        ];
-        internal = true;
-        default = { };
-      };
-    };
-
   mkSubModules = (
     foldl' (a: b: a // b) { } (
       mapAttrsToList (
@@ -304,82 +202,6 @@ let
       ) exporterOpts
     )
   );
-
-  mkExporterConf =
-    {
-      name,
-      conf,
-      serviceOpts,
-    }:
-    let
-      enableDynamicUser = serviceOpts.serviceConfig.DynamicUser or true;
-      nftables = config.networking.nftables.enable;
-    in
-    mkIf conf.enable {
-      warnings = conf.warnings or [ ];
-      assertions = conf.assertions or [ ];
-      users.users."${name}-exporter" = (
-        mkIf (conf.user == "${name}-exporter" && !enableDynamicUser) {
-          description = "Prometheus ${name} exporter service user";
-          isSystemUser = true;
-          inherit (conf) group;
-        }
-      );
-      users.groups = mkMerge [
-        (mkIf (conf.group == "${name}-exporter" && !enableDynamicUser) {
-          "${name}-exporter" = { };
-        })
-        (mkIf (name == "smartctl") {
-          "smartctl-exporter-access" = { };
-        })
-      ];
-      services.udev.extraRules = mkIf (name == "smartctl") ''
-        ACTION=="add", SUBSYSTEM=="nvme", KERNEL=="nvme[0-9]*", RUN+="${pkgs.acl}/bin/setfacl -m g:smartctl-exporter-access:rw /dev/$kernel"
-      '';
-      networking.firewall.extraCommands = mkIf (conf.openFirewall && !nftables) (concatStrings [
-        "ip46tables -A nixos-fw ${conf.firewallFilter} "
-        "-m comment --comment ${name}-exporter -j nixos-fw-accept"
-      ]);
-      networking.firewall.extraInputRules = mkIf (conf.openFirewall && nftables) conf.firewallRules;
-      systemd.services."prometheus-${name}-exporter" = mkMerge ([
-        {
-          wantedBy = [ "multi-user.target" ];
-          after = [ "network.target" ];
-          serviceConfig.Restart = mkDefault "always";
-          serviceConfig.PrivateTmp = mkDefault true;
-          serviceConfig.WorkingDirectory = mkDefault /tmp;
-          serviceConfig.DynamicUser = mkDefault enableDynamicUser;
-          serviceConfig.User = mkDefault conf.user;
-          serviceConfig.Group = conf.group;
-          # Hardening
-          serviceConfig.CapabilityBoundingSet = mkDefault [ "" ];
-          serviceConfig.DeviceAllow = [ "" ];
-          serviceConfig.LockPersonality = true;
-          serviceConfig.MemoryDenyWriteExecute = true;
-          serviceConfig.NoNewPrivileges = true;
-          serviceConfig.PrivateDevices = mkDefault true;
-          serviceConfig.ProtectClock = mkDefault true;
-          serviceConfig.ProtectControlGroups = true;
-          serviceConfig.ProtectHome = true;
-          serviceConfig.ProtectHostname = true;
-          serviceConfig.ProtectKernelLogs = true;
-          serviceConfig.ProtectKernelModules = true;
-          serviceConfig.ProtectKernelTunables = true;
-          serviceConfig.ProtectSystem = mkDefault "strict";
-          serviceConfig.RemoveIPC = true;
-          serviceConfig.RestrictAddressFamilies = [
-            "AF_INET"
-            "AF_INET6"
-          ];
-          serviceConfig.RestrictNamespaces = true;
-          serviceConfig.RestrictRealtime = true;
-          serviceConfig.RestrictSUIDSGID = true;
-          serviceConfig.SystemCallArchitectures = "native";
-          serviceConfig.UMask = "0077";
-        }
-        serviceOpts
-      ]);
-    };
 in
 {
 
diff --git a/nixos/modules/services/monitoring/prometheus/mk-downstream-exporter.nix b/nixos/modules/services/monitoring/prometheus/mk-downstream-exporter.nix
new file mode 100644
index 000000000000..04a8ecf0b1ad
--- /dev/null
+++ b/nixos/modules/services/monitoring/prometheus/mk-downstream-exporter.nix
@@ -0,0 +1,16 @@
+{ name, file }:
+{
+  config,
+  pkgs,
+  lib,
+  options,
+  utils,
+  ...
+}@args:
+
+with (import ./mk-exporter.nix config.networking.nftables.enable lib pkgs);
+
+{
+  options.services.prometheus.exporters = mkDownstreamOptions name (import file args);
+  config = mkDownstreamConfig name (import file args) config.services.prometheus.exporters.${name};
+}
diff --git a/nixos/modules/services/monitoring/prometheus/mk-exporter.nix b/nixos/modules/services/monitoring/prometheus/mk-exporter.nix
new file mode 100644
index 000000000000..c17b95a53170
--- /dev/null
+++ b/nixos/modules/services/monitoring/prometheus/mk-exporter.nix
@@ -0,0 +1,229 @@
+nftables: lib: pkgs:
+
+let
+  inherit (lib)
+    concatStrings
+    foldl
+    foldl'
+    genAttrs
+    literalExpression
+    maintainers
+    mapAttrs
+    mapAttrsToList
+    mkDefault
+    mkEnableOption
+    mkIf
+    mkMerge
+    mkOption
+    optional
+    types
+    mkOptionDefault
+    flip
+    attrNames
+    xor
+    ;
+
+  mkExporterOpts = (
+    { name, port }:
+    {
+      enable = mkEnableOption "the prometheus ${name} exporter";
+      port = mkOption {
+        type = types.port;
+        default = port;
+        description = ''
+          Port to listen on.
+        '';
+      };
+      listenAddress = mkOption {
+        type = types.str;
+        default = "0.0.0.0";
+        description = ''
+          Address to listen on.
+        '';
+      };
+      extraFlags = mkOption {
+        type = types.listOf types.str;
+        default = [ ];
+        description = ''
+          Extra commandline options to pass to the ${name} exporter.
+        '';
+      };
+      openFirewall = mkOption {
+        type = types.bool;
+        default = false;
+        description = ''
+          Open port in firewall for incoming connections.
+        '';
+      };
+      firewallFilter = mkOption {
+        type = types.nullOr types.str;
+        default = null;
+        example = literalExpression ''
+          "-i eth0 -p tcp -m tcp --dport ${toString port}"
+        '';
+        description = ''
+          Specify a filter for iptables to use when
+          {option}`services.prometheus.exporters.${name}.openFirewall`
+          is true. It is used as `ip46tables -I nixos-fw firewallFilter -j nixos-fw-accept`.
+        '';
+      };
+      firewallRules = mkOption {
+        type = types.nullOr types.lines;
+        default = null;
+        example = literalExpression ''
+          iifname "eth0" tcp dport ${toString port} counter accept
+        '';
+        description = ''
+          Specify rules for nftables to add to the input chain
+          when {option}`services.prometheus.exporters.${name}.openFirewall` is true.
+        '';
+      };
+      user = mkOption {
+        type = types.str;
+        default = "${name}-exporter";
+        description = ''
+          User name under which the ${name} exporter shall be run.
+        '';
+      };
+      group = mkOption {
+        type = types.str;
+        default = "${name}-exporter";
+        description = ''
+          Group under which the ${name} exporter shall be run.
+        '';
+      };
+    }
+  );
+
+  mkSubModule =
+    {
+      name,
+      port,
+      extraOpts,
+      imports,
+    }:
+    {
+      ${name} = mkOption {
+        type = types.submodule [
+          {
+            inherit imports;
+            options = (
+              mkExporterOpts {
+                inherit name port;
+              }
+              // extraOpts
+            );
+          }
+          (
+            { config, ... }:
+            mkIf config.openFirewall {
+              firewallFilter = mkDefault "-p tcp -m tcp --dport ${toString config.port}";
+              firewallRules = mkDefault ''tcp dport ${toString config.port} accept comment "${name}-exporter"'';
+            }
+          )
+        ];
+        internal = true;
+        default = { };
+      };
+    };
+
+  mkExporterConf =
+    {
+      name,
+      conf,
+      serviceOpts,
+    }:
+    let
+      enableDynamicUser = serviceOpts.serviceConfig.DynamicUser or true;
+    in
+    mkIf conf.enable {
+      warnings = conf.warnings or [ ];
+      assertions = conf.assertions or [ ];
+      users.users."${name}-exporter" = (
+        mkIf (conf.user == "${name}-exporter" && !enableDynamicUser) {
+          description = "Prometheus ${name} exporter service user";
+          isSystemUser = true;
+          inherit (conf) group;
+        }
+      );
+      users.groups = mkMerge [
+        (mkIf (conf.group == "${name}-exporter" && !enableDynamicUser) {
+          "${name}-exporter" = { };
+        })
+        (mkIf (name == "smartctl") {
+          "smartctl-exporter-access" = { };
+        })
+      ];
+      services.udev.extraRules = mkIf (name == "smartctl") ''
+        ACTION=="add", SUBSYSTEM=="nvme", KERNEL=="nvme[0-9]*", RUN+="${pkgs.acl}/bin/setfacl -m g:smartctl-exporter-access:rw /dev/$kernel"
+      '';
+      networking.firewall.extraCommands = mkIf (conf.openFirewall && !nftables) (concatStrings [
+        "ip46tables -A nixos-fw ${conf.firewallFilter} "
+        "-m comment --comment ${name}-exporter -j nixos-fw-accept"
+      ]);
+      networking.firewall.extraInputRules = mkIf (conf.openFirewall && nftables) conf.firewallRules;
+      systemd.services."prometheus-${name}-exporter" = mkMerge ([
+        {
+          wantedBy = [ "multi-user.target" ];
+          after = [ "network.target" ];
+          serviceConfig.Restart = mkDefault "always";
+          serviceConfig.PrivateTmp = mkDefault true;
+          serviceConfig.WorkingDirectory = mkDefault /tmp;
+          serviceConfig.DynamicUser = mkDefault enableDynamicUser;
+          serviceConfig.User = mkDefault conf.user;
+          serviceConfig.Group = conf.group;
+          # Hardening
+          serviceConfig.CapabilityBoundingSet = mkDefault [ "" ];
+          serviceConfig.DeviceAllow = [ "" ];
+          serviceConfig.LockPersonality = true;
+          serviceConfig.MemoryDenyWriteExecute = true;
+          serviceConfig.NoNewPrivileges = true;
+          serviceConfig.PrivateDevices = mkDefault true;
+          serviceConfig.ProtectClock = mkDefault true;
+          serviceConfig.ProtectControlGroups = true;
+          serviceConfig.ProtectHome = true;
+          serviceConfig.ProtectHostname = true;
+          serviceConfig.ProtectKernelLogs = true;
+          serviceConfig.ProtectKernelModules = true;
+          serviceConfig.ProtectKernelTunables = true;
+          serviceConfig.ProtectSystem = mkDefault "strict";
+          serviceConfig.RemoveIPC = true;
+          serviceConfig.RestrictAddressFamilies = [
+            "AF_INET"
+            "AF_INET6"
+          ];
+          serviceConfig.RestrictNamespaces = true;
+          serviceConfig.RestrictRealtime = true;
+          serviceConfig.RestrictSUIDSGID = true;
+          serviceConfig.SystemCallArchitectures = "native";
+          serviceConfig.UMask = "0077";
+        }
+        serviceOpts
+      ]);
+    };
+
+  mkDownstreamOptions =
+    name: opts:
+    mkSubModule {
+      inherit name;
+      inherit (opts) port;
+      extraOpts = opts.extraOpts or { };
+      imports = opts.imports or [ ];
+    };
+
+  mkDownstreamConfig =
+    name: opts: cfg:
+    mkExporterConf {
+      inherit name;
+      inherit (opts) serviceOpts;
+      conf = cfg;
+    };
+in
+{
+  inherit
+    mkExporterConf
+    mkSubModule
+    mkDownstreamOptions
+    mkDownstreamConfig
+    ;
+}
