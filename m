From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/53] nixos/services.caddy: remove `with lib;`
Date: Tue, 27 Aug 2024 20:59:33 +0000
Message-ID: <337799.patch.b98f74934581@nixpkgs.nixlore.dev>
In-Reply-To: <337799@nixpkgs.nixlore.dev>
References: <337799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337799/commits/b98f74934581d9a9c70a7b7935f8f5ca83c83700
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/web-servers/caddy/default.nix    | 139 +++++++++---------
 1 file changed, 68 insertions(+), 71 deletions(-)

diff --git a/nixos/modules/services/web-servers/caddy/default.nix b/nixos/modules/services/web-servers/caddy/default.nix
index d87a04e0f5f1..8684bb37d91e 100644
--- a/nixos/modules/services/web-servers/caddy/default.nix
+++ b/nixos/modules/services/web-servers/caddy/default.nix
@@ -4,18 +4,15 @@
   pkgs,
   ...
 }:
-
-with lib;
-
 let
   cfg = config.services.caddy;
 
   certs = config.security.acme.certs;
-  virtualHosts = attrValues cfg.virtualHosts;
-  acmeEnabledVhosts = filter (hostOpts: hostOpts.useACMEHost != null) virtualHosts;
-  vhostCertNames = unique (map (hostOpts: hostOpts.useACMEHost) acmeEnabledVhosts);
-  dependentCertNames = filter (cert: certs.${cert}.dnsProvider == null) vhostCertNames; # those that might depend on the HTTP server
-  independentCertNames = filter (cert: certs.${cert}.dnsProvider != null) vhostCertNames; # those that don't depend on the HTTP server
+  virtualHosts = lib.attrValues cfg.virtualHosts;
+  acmeEnabledVhosts = lib.filter (hostOpts: hostOpts.useACMEHost != null) virtualHosts;
+  vhostCertNames = lib.unique (map (hostOpts: hostOpts.useACMEHost) acmeEnabledVhosts);
+  dependentCertNames = lib.filter (cert: certs.${cert}.dnsProvider == null) vhostCertNames; # those that might depend on the HTTP server
+  independentCertNames = lib.filter (cert: certs.${cert}.dnsProvider != null) vhostCertNames; # those that don't depend on the HTTP server
 
   mkVHostConf =
     hostOpts:
@@ -23,11 +20,11 @@ let
       sslCertDir = config.security.acme.certs.${hostOpts.useACMEHost}.directory;
     in
     ''
-      ${hostOpts.hostName} ${concatStringsSep " " hostOpts.serverAliases} {
-        ${optionalString (
+      ${hostOpts.hostName} ${lib.concatStringsSep " " hostOpts.serverAliases} {
+        ${lib.optionalString (
           hostOpts.listenAddresses != [ ]
-        ) "bind ${concatStringsSep " " hostOpts.listenAddresses}"}
-        ${optionalString (
+        ) "bind ${lib.concatStringsSep " " hostOpts.listenAddresses}"}
+        ${lib.optionalString (
           hostOpts.useACMEHost != null
         ) "tls ${sslCertDir}/cert.pem ${sslCertDir}/key.pem"}
         log {
@@ -50,7 +47,7 @@ let
             ${cfg.globalConfig}
           }
           ${cfg.extraConfig}
-          ${concatMapStringsSep "\n" mkVHostConf virtualHosts}
+          ${lib.concatMapStringsSep "\n" mkVHostConf virtualHosts}
         '';
 
         Caddyfile-formatted =
@@ -73,22 +70,22 @@ let
 in
 {
   imports = [
-    (mkRemovedOptionModule [
+    (lib.mkRemovedOptionModule [
       "services"
       "caddy"
       "agree"
     ] "this option is no longer necessary for Caddy 2")
-    (mkRenamedOptionModule [ "services" "caddy" "ca" ] [ "services" "caddy" "acmeCA" ])
-    (mkRenamedOptionModule [ "services" "caddy" "config" ] [ "services" "caddy" "extraConfig" ])
+    (lib.mkRenamedOptionModule [ "services" "caddy" "ca" ] [ "services" "caddy" "acmeCA" ])
+    (lib.mkRenamedOptionModule [ "services" "caddy" "config" ] [ "services" "caddy" "extraConfig" ])
   ];
 
   # interface
   options.services.caddy = {
-    enable = mkEnableOption "Caddy web server";
+    enable = lib.mkEnableOption "Caddy web server";
 
-    user = mkOption {
+    user = lib.mkOption {
       default = "caddy";
-      type = types.str;
+      type = lib.types.str;
       description = ''
         User account under which caddy runs.
 
@@ -100,9 +97,9 @@ in
       '';
     };
 
-    group = mkOption {
+    group = lib.mkOption {
       default = "caddy";
-      type = types.str;
+      type = lib.types.str;
       description = ''
         Group under which caddy runs.
 
@@ -114,10 +111,10 @@ in
       '';
     };
 
-    package = mkPackageOption pkgs "caddy" { };
+    package = lib.mkPackageOption pkgs "caddy" { };
 
-    dataDir = mkOption {
-      type = types.path;
+    dataDir = lib.mkOption {
+      type = lib.types.path;
       default = "/var/lib/caddy";
       description = ''
         The data directory for caddy.
@@ -133,8 +130,8 @@ in
       '';
     };
 
-    logDir = mkOption {
-      type = types.path;
+    logDir = lib.mkOption {
+      type = lib.types.path;
       default = "/var/log/caddy";
       description = ''
         Directory for storing Caddy access logs.
@@ -147,12 +144,12 @@ in
       '';
     };
 
-    logFormat = mkOption {
-      type = types.lines;
+    logFormat = lib.mkOption {
+      type = lib.types.lines;
       default = ''
         level ERROR
       '';
-      example = literalExpression ''
+      example = lib.literalExpression ''
         mkForce "level INFO";
       '';
       description = ''
@@ -162,11 +159,11 @@ in
       '';
     };
 
-    configFile = mkOption {
-      type = types.path;
+    configFile = lib.mkOption {
+      type = lib.types.path;
       default = configFile;
       defaultText = "A Caddyfile automatically generated by values from services.caddy.*";
-      example = literalExpression ''
+      example = lib.literalExpression ''
         pkgs.writeText "Caddyfile" '''
           example.com
 
@@ -183,17 +180,17 @@ in
       '';
     };
 
-    adapter = mkOption {
+    adapter = lib.mkOption {
       default =
         if ((cfg.configFile != configFile) || (builtins.baseNameOf cfg.configFile) == "Caddyfile") then
           "caddyfile"
         else
           null;
-      defaultText = literalExpression ''
+      defaultText = lib.literalExpression ''
         if ((cfg.configFile != configFile) || (builtins.baseNameOf cfg.configFile) == "Caddyfile") then "caddyfile" else null
       '';
-      example = literalExpression "nginx";
-      type = with types; nullOr str;
+      example = lib.literalExpression "nginx";
+      type = with lib.types; nullOr str;
       description = ''
         Name of the config adapter to use.
         See <https://caddyserver.com/docs/config-adapters>
@@ -213,16 +210,16 @@ in
       '';
     };
 
-    resume = mkOption {
+    resume = lib.mkOption {
       default = false;
-      type = types.bool;
+      type = lib.types.bool;
       description = ''
         Use saved config, if any (and prefer over any specified configuration passed with `--config`).
       '';
     };
 
-    globalConfig = mkOption {
-      type = types.lines;
+    globalConfig = lib.mkOption {
+      type = lib.types.lines;
       default = "";
       example = ''
         debug
@@ -241,8 +238,8 @@ in
       '';
     };
 
-    extraConfig = mkOption {
-      type = types.lines;
+    extraConfig = lib.mkOption {
+      type = lib.types.lines;
       default = "";
       example = ''
         example.com {
@@ -257,10 +254,10 @@ in
       '';
     };
 
-    virtualHosts = mkOption {
-      type = with types; attrsOf (submodule (import ./vhost-options.nix { inherit cfg; }));
+    virtualHosts = lib.mkOption {
+      type = with lib.types; attrsOf (submodule (import ./vhost-options.nix { inherit cfg; }));
       default = { };
-      example = literalExpression ''
+      example = lib.literalExpression ''
         {
           "hydra.example.com" = {
             serverAliases = [ "www.hydra.example.com" ];
@@ -276,10 +273,10 @@ in
       '';
     };
 
-    acmeCA = mkOption {
+    acmeCA = lib.mkOption {
       default = null;
       example = "https://acme-v02.api.letsencrypt.org/directory";
-      type = with types; nullOr str;
+      type = with lib.types; nullOr str;
       description = ''
         ::: {.note}
         Sets the [`acme_ca` option](https://caddyserver.com/docs/caddyfile/options#acme-ca)
@@ -297,9 +294,9 @@ in
       '';
     };
 
-    email = mkOption {
+    email = lib.mkOption {
       default = null;
-      type = with types; nullOr str;
+      type = with lib.types; nullOr str;
       description = ''
         Your email address. Mainly used when creating an ACME account with your
         CA, and is highly recommended in case there are problems with your
@@ -307,9 +304,9 @@ in
       '';
     };
 
-    enableReload = mkOption {
+    enableReload = lib.mkOption {
       default = true;
-      type = types.bool;
+      type = lib.types.bool;
       description = ''
         Reload Caddy instead of restarting it when configuration file changes.
 
@@ -323,7 +320,7 @@ in
       '';
     };
 
-    settings = mkOption {
+    settings = lib.mkOption {
       type = settingsFormat.type;
       default = { };
       description = ''
@@ -344,8 +341,8 @@ in
       '';
     };
 
-    environmentFile = mkOption {
-      type = with types; nullOr path;
+    environmentFile = lib.mkOption {
+      type = with lib.types; nullOr path;
       default = null;
       example = "/run/secrets/caddy.env";
       description = ''
@@ -381,7 +378,7 @@ in
   };
 
   # implementation
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
 
     assertions =
       [
@@ -400,16 +397,16 @@ in
       ) vhostCertNames;
 
     services.caddy.globalConfig = ''
-      ${optionalString (cfg.email != null) "email ${cfg.email}"}
-      ${optionalString (cfg.acmeCA != null) "acme_ca ${cfg.acmeCA}"}
+      ${lib.optionalString (cfg.email != null) "email ${cfg.email}"}
+      ${lib.optionalString (cfg.acmeCA != null) "acme_ca ${cfg.acmeCA}"}
       log {
         ${cfg.logFormat}
       }
     '';
 
     # https://github.com/quic-go/quic-go/wiki/UDP-Buffer-Sizes
-    boot.kernel.sysctl."net.core.rmem_max" = mkDefault 2500000;
-    boot.kernel.sysctl."net.core.wmem_max" = mkDefault 2500000;
+    boot.kernel.sysctl."net.core.rmem_max" = lib.mkDefault 2500000;
+    boot.kernel.sysctl."net.core.wmem_max" = lib.mkDefault 2500000;
 
     systemd.packages = [ cfg.package ];
     systemd.services.caddy = {
@@ -422,13 +419,13 @@ in
       wantedBy = [ "multi-user.target" ];
       startLimitIntervalSec = 14400;
       startLimitBurst = 10;
-      reloadTriggers = optional cfg.enableReload cfg.configFile;
-      restartTriggers = optional (!cfg.enableReload) cfg.configFile;
+      reloadTriggers = lib.optional cfg.enableReload cfg.configFile;
+      restartTriggers = lib.optional (!cfg.enableReload) cfg.configFile;
 
       serviceConfig =
         let
           runOptions = ''--config ${configPath} ${
-            optionalString (cfg.adapter != null) "--adapter ${cfg.adapter}"
+            lib.optionalString (cfg.adapter != null) "--adapter ${cfg.adapter}"
           }'';
         in
         {
@@ -437,7 +434,7 @@ in
           # If the empty string is assigned to this option, the list of commands to start is reset, prior assignments of this option will have no effect.
           ExecStart = [
             ""
-            ''${cfg.package}/bin/caddy run ${runOptions} ${optionalString cfg.resume "--resume"}''
+            ''${cfg.package}/bin/caddy run ${runOptions} ${lib.optionalString cfg.resume "--resume"}''
           ];
           # Validating the configuration before applying it ensures we’ll get a proper error that will be reported when switching to the configuration
           ExecReload = [
@@ -446,12 +443,12 @@ in
           User = cfg.user;
           Group = cfg.group;
           ReadWritePaths = [ cfg.dataDir ];
-          StateDirectory = mkIf (cfg.dataDir == "/var/lib/caddy") [ "caddy" ];
-          LogsDirectory = mkIf (cfg.logDir == "/var/log/caddy") [ "caddy" ];
+          StateDirectory = lib.mkIf (cfg.dataDir == "/var/lib/caddy") [ "caddy" ];
+          LogsDirectory = lib.mkIf (cfg.logDir == "/var/log/caddy") [ "caddy" ];
           Restart = "on-failure";
           RestartPreventExitStatus = 1;
           RestartSec = "5s";
-          EnvironmentFile = optional (cfg.environmentFile != null) cfg.environmentFile;
+          EnvironmentFile = lib.optional (cfg.environmentFile != null) cfg.environmentFile;
 
           # TODO: attempt to upstream these options
           NoNewPrivileges = true;
@@ -460,7 +457,7 @@ in
         };
     };
 
-    users.users = optionalAttrs (cfg.user == "caddy") {
+    users.users = lib.optionalAttrs (cfg.user == "caddy") {
       caddy = {
         group = cfg.group;
         uid = config.ids.uids.caddy;
@@ -468,7 +465,7 @@ in
       };
     };
 
-    users.groups = optionalAttrs (cfg.group == "caddy") {
+    users.groups = lib.optionalAttrs (cfg.group == "caddy") {
       caddy.gid = config.ids.gids.caddy;
     };
 
@@ -476,13 +473,13 @@ in
       let
         certCfg = map (
           certName:
-          nameValuePair certName {
-            group = mkDefault cfg.group;
+          lib.nameValuePair certName {
+            group = lib.mkDefault cfg.group;
             reloadServices = [ "caddy.service" ];
           }
         ) vhostCertNames;
       in
-      listToAttrs certCfg;
+      lib.listToAttrs certCfg;
 
     environment.etc.${etcConfigFile}.source = cfg.configFile;
   };
