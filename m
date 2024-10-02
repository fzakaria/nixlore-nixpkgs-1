From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/nginx: report actual vhosts name in assertions/warnings
Date: Wed, 02 Oct 2024 11:36:41 +0000
Message-ID: <345913.patch.e9a487cd0626@nixpkgs.nixlore.dev>
In-Reply-To: <345913@nixpkgs.nixlore.dev>
References: <345913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345913/commits/e9a487cd062661eed932000f141678fab7b61945
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/web-servers/nginx/default.nix    | 79 +----------------
 .../web-servers/nginx/vhost-options.nix       | 84 ++++++++++++++++++-
 2 files changed, 87 insertions(+), 76 deletions(-)

diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index 922df1ea03ab..43e9e97384e6 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -1121,45 +1121,9 @@ in
   ];
 
   config = mkIf cfg.enable {
-    warnings =
-    let
-      deprecatedSSL = name: config: optional config.enableSSL
-      ''
-        config.services.nginx.virtualHosts.<name>.enableSSL is deprecated,
-        use config.services.nginx.virtualHosts.<name>.onlySSL instead.
-      '';
-
-    in flatten (mapAttrsToList deprecatedSSL virtualHosts);
-
-    assertions =
-    let
-      hostOrAliasIsNull = l: l.root == null || l.alias == null;
-    in [
-      {
-        assertion = all (host: all hostOrAliasIsNull (attrValues host.locations)) (attrValues virtualHosts);
-        message = "Only one of nginx root or alias can be specified on a location.";
-      }
-
-      {
-        assertion = all (host: with host;
-          count id [ addSSL (onlySSL || enableSSL) forceSSL rejectSSL ] <= 1
-        ) (attrValues virtualHosts);
-        message = ''
-          Options services.nginx.service.virtualHosts.<name>.addSSL,
-          services.nginx.virtualHosts.<name>.onlySSL,
-          services.nginx.virtualHosts.<name>.forceSSL and
-          services.nginx.virtualHosts.<name>.rejectSSL are mutually exclusive.
-        '';
-      }
-
-      {
-        assertion = all (host: !(host.enableACME && host.useACMEHost != null)) (attrValues virtualHosts);
-        message = ''
-          Options services.nginx.service.virtualHosts.<name>.enableACME and
-          services.nginx.virtualHosts.<name>.useACMEHost are mutually exclusive.
-        '';
-      }
+    warnings = concatMap (host: host.warnings) (lib.attrValues virtualHosts);
 
+    assertions = [
       {
         assertion = cfg.package.pname != "nginxQuic" && cfg.package.pname != "angieQuic" -> !(cfg.enableQuicBPF);
         message = ''
@@ -1168,49 +1132,14 @@ in
           `services.nginx.package = pkgs.angieQuic;`.
         '';
       }
-
-      {
-        assertion = cfg.package.pname != "nginxQuic" && cfg.package.pname != "angieQuic" -> all (host: !host.quic) (attrValues virtualHosts);
-        message = ''
-          services.nginx.service.virtualHosts.<name>.quic requires using nginxQuic or angie packages,
-          which can be achieved by setting `services.nginx.package = pkgs.nginxQuic;` or
-          `services.nginx.package = pkgs.angieQuic;`.
-        '';
-      }
-
-      {
-        # The idea is to understand whether there is a virtual host with a listen configuration
-        # that requires ACME configuration but has no HTTP listener which will make deterministically fail
-        # this operation.
-        # Options' priorities are the following at the moment:
-        # listen (vhost) > defaultListen (server) > listenAddresses (vhost) > defaultListenAddresses (server)
-        assertion =
-        let
-          hasAtLeastHttpListener = listenOptions: any (listenLine: if listenLine ? proxyProtocol then !listenLine.proxyProtocol else true) listenOptions;
-          hasAtLeastDefaultHttpListener = if cfg.defaultListen != [] then hasAtLeastHttpListener cfg.defaultListen else (cfg.defaultListenAddresses != []);
-        in
-          all (host:
-            let
-              hasAtLeastVhostHttpListener = if host.listen != [] then hasAtLeastHttpListener host.listen else (host.listenAddresses != []);
-              vhostAuthority = host.listen != [] || (cfg.defaultListen == [] && host.listenAddresses != []);
-            in
-              # Either vhost has precedence and we need a vhost specific http listener
-              # Either vhost set nothing and inherit from server settings
-              host.enableACME -> ((vhostAuthority && hasAtLeastVhostHttpListener) || (!vhostAuthority && hasAtLeastDefaultHttpListener))
-          ) (attrValues virtualHosts);
-        message = ''
-          services.nginx.virtualHosts.<name>.enableACME requires a HTTP listener
-          to answer to ACME requests.
-        '';
-      }
-
       {
         assertion = cfg.resolver.ipv4 || cfg.resolver.ipv6;
         message = ''
           At least one of services.nginx.resolver.ipv4 and services.nginx.resolver.ipv6 must be true.
         '';
       }
-    ] ++ map (name: mkCertOwnershipAssertion {
+    ] ++ lib.flatten (map (host: host.assertions) (lib.attrValues virtualHosts))
+    ++ map (name: mkCertOwnershipAssertion {
       cert = config.security.acme.certs.${name};
       groups = config.users.groups;
       services = [ config.systemd.services.nginx ] ++ lib.optional (cfg.enableReload || vhostCertNames != []) config.systemd.services.nginx-config-reload;
diff --git a/nixos/modules/services/web-servers/nginx/vhost-options.nix b/nixos/modules/services/web-servers/nginx/vhost-options.nix
index 895fa8499715..0b8f84cd8961 100644
--- a/nixos/modules/services/web-servers/nginx/vhost-options.nix
+++ b/nixos/modules/services/web-servers/nginx/vhost-options.nix
@@ -4,10 +4,28 @@
 # the user/group to run under.)
 
 { config, lib, ... }:
+let
+  global-config = config;
+in
+{ config, name, ... }:
 
 with lib;
 {
   options = {
+    assertions = mkOption {
+      type = types.listOf (types.attrsOf types.unspecified);
+      default = [ ];
+      description = "This is just a helper option to carry assertions out of virtualHosts.";
+      internal = true;
+    };
+
+    warnings = mkOption {
+      type = types.listOf types.str;
+      default = [ ];
+      description = "This is just a helper option to carry warnings out of virtualHosts.";
+      internal = true;
+    };
+
     serverName = mkOption {
       type = types.nullOr types.str;
       default = null;
@@ -351,7 +369,8 @@ with lib;
 
     locations = mkOption {
       type = types.attrsOf (types.submodule (import ./location-options.nix {
-        inherit lib config;
+        config = global-config;
+        inherit lib;
       }));
       default = {};
       example = literalExpression ''
@@ -364,4 +383,67 @@ with lib;
       description = "Declarative location config";
     };
   };
+
+  config = let
+   inherit (global-config.services.nginx) package;
+  in {
+    warnings = optional config.enableSSL
+      ''
+        config.services.nginx.virtualHosts."${name}".enableSSL is deprecated,
+        use config.services.nginx.virtualHosts."${name}".onlySSL instead.
+      '';
+
+    assertions = [
+      {
+        assertion = all (l: l.root == null || l.alias == null) (attrValues config.locations);
+        message = "Only one of nginx root or alias can be specified on a location.";
+      }
+      {
+        assertion = count id [ config.addSSL (config.onlySSL || config.enableSSL) config.forceSSL config.rejectSSL ] <= 1;
+        message = ''
+          Options services.nginx.service.virtualHosts."${name}".addSSL,
+          services.nginx.virtualHosts."${name}".onlySSL,
+          services.nginx.virtualHosts."${name}".forceSSL and
+          services.nginx.virtualHosts."${name}".rejectSSL are mutually exclusive.
+        '';
+      }
+      {
+        assertion = !(config.enableACME && config.useACMEHost != null);
+        message = ''
+          Options services.nginx.service.virtualHosts."${name}".enableACME and
+          services.nginx.virtualHosts."${name}".useACMEHost are mutually exclusive.
+        '';
+      }
+      {
+        assertion = package.pname != "nginxQuic" && package.pname != "angieQuic" -> !config.quic;
+        message = ''
+          services.nginx.service.virtualHosts."${name}".quic requires using nginxQuic or angie packages,
+          which can be achieved by setting `services.nginx.package = pkgs.nginxQuic;` or
+          `services.nginx.package = pkgs.angieQuic;`.
+        '';
+      }
+      {
+        # The idea is to understand whether there is a virtual host with a listen configuration
+        # that requires ACME configuration but has no HTTP listener which will make deterministically fail
+        # this operation.
+        # Options' priorities are the following at the moment:
+        # listen (vhost) > defaultListen (server) > listenAddresses (vhost) > defaultListenAddresses (server)
+        assertion =
+        let
+          cfg = global-config.services.nginx;
+          hasAtLeastHttpListener = listenOptions: any (listenLine: if listenLine ? proxyProtocol then !listenLine.proxyProtocol else true) listenOptions;
+          hasAtLeastDefaultHttpListener = if cfg.defaultListen != [] then hasAtLeastHttpListener cfg.defaultListen else (cfg.defaultListenAddresses != []);
+          hasAtLeastVhostHttpListener = if config.listen != [] then hasAtLeastHttpListener config.listen else (config.listenAddresses != []);
+          vhostAuthority = config.listen != [] || (cfg.defaultListen == [] && config.listenAddresses != []);
+        in
+          # Either vhost has precedence and we need a vhost specific http listener
+          # Either vhost set nothing and inherit from server settings
+          config.enableACME -> ((vhostAuthority && hasAtLeastVhostHttpListener) || (!vhostAuthority && hasAtLeastDefaultHttpListener));
+        message = ''
+          services.nginx.virtualHosts."${name}".enableACME requires a HTTP listener
+          to answer to ACME requests.
+        '';
+      }
+    ];
+  };
 }
