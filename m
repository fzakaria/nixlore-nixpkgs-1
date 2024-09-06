From: "Kristoffer Dalby" <kristoffer@tailscale.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/headscale: update module to headscale 0.23.0
Date: Fri, 06 Sep 2024 11:24:10 +0000
Message-ID: <340054.patch.abb3b0089b3e@nixpkgs.nixlore.dev>
In-Reply-To: <340054@nixpkgs.nixlore.dev>
References: <340054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340054/commits/abb3b0089b3e6a507367d55b59563dedd8dbe333
X-GitHub-Login: kradalby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Kristoffer Dalby <kristoffer@tailscale.com>
---
 .../modules/services/networking/headscale.nix | 445 +++++++++---------
 1 file changed, 219 insertions(+), 226 deletions(-)

diff --git a/nixos/modules/services/networking/headscale.nix b/nixos/modules/services/networking/headscale.nix
index 645d4fe9c069..622a13fe7b61 100644
--- a/nixos/modules/services/networking/headscale.nix
+++ b/nixos/modules/services/networking/headscale.nix
@@ -1,9 +1,9 @@
-{ config
-, lib
-, pkgs
-, ...
-}:
-with lib; let
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}: let
   cfg = config.services.headscale;
 
   dataDir = "/var/lib/headscale";
@@ -17,20 +17,19 @@ with lib; let
     unix_socket = "${runDir}/headscale.sock";
   };
 
-  settingsFormat = pkgs.formats.yaml { };
+  settingsFormat = pkgs.formats.yaml {};
   configFile = settingsFormat.generate "headscale.yaml" cfg.settings;
   cliConfigFile = settingsFormat.generate "headscale.yaml" cliConfig;
-in
-{
+in {
   options = {
     services.headscale = {
-      enable = mkEnableOption "headscale, Open Source coordination server for Tailscale";
+      enable = lib.mkEnableOption "headscale, Open Source coordination server for Tailscale";
 
-      package = mkPackageOption pkgs "headscale" { };
+      package = lib.mkPackageOption pkgs "headscale" {};
 
-      user = mkOption {
+      user = lib.mkOption {
         default = "headscale";
-        type = types.str;
+        type = lib.types.str;
         description = ''
           User account under which headscale runs.
 
@@ -42,9 +41,9 @@ in
         '';
       };
 
-      group = mkOption {
+      group = lib.mkOption {
         default = "headscale";
-        type = types.str;
+        type = lib.types.str;
         description = ''
           Group under which headscale runs.
 
@@ -56,8 +55,8 @@ in
         '';
       };
 
-      address = mkOption {
-        type = types.str;
+      address = lib.mkOption {
+        type = lib.types.str;
         default = "127.0.0.1";
         description = ''
           Listening address of headscale.
@@ -65,8 +64,8 @@ in
         example = "0.0.0.0";
       };
 
-      port = mkOption {
-        type = types.port;
+      port = lib.mkOption {
+        type = lib.types.port;
         default = 8080;
         description = ''
           Listening port of headscale.
@@ -74,18 +73,33 @@ in
         example = 443;
       };
 
-      settings = mkOption {
+      settings = lib.mkOption {
         description = ''
           Overrides to {file}`config.yaml` as a Nix attribute set.
           Check the [example config](https://github.com/juanfont/headscale/blob/main/config-example.yaml)
           for possible options.
         '';
-        type = types.submodule {
+        type = lib.types.submodule {
           freeformType = settingsFormat.type;
 
+          imports = with lib; [
+            (mkAliasOptionModule ["acl_policy_path"] ["policy" "path"])
+            (mkAliasOptionModule ["db_host"] ["database" "postgres" "host"])
+            (mkAliasOptionModule ["db_name"] ["database" "postgres" "name"])
+            (mkAliasOptionModule ["db_password_file"] ["database" "postgres" "password_file"])
+            (mkAliasOptionModule ["db_path"] ["database" "sqlite" "path"])
+            (mkAliasOptionModule ["db_port"] ["database" "postgres" "port"])
+            (mkAliasOptionModule ["db_type"] ["database" "type"])
+            (mkAliasOptionModule ["db_user"] ["database" "postgres" "user"])
+            (mkAliasOptionModule ["dns_config" "base_domain"] ["dns" "base_domain"])
+            (mkAliasOptionModule ["dns_config" "domains"] ["dns" "search_domains"])
+            (mkAliasOptionModule ["dns_config" "magic_dns"] ["dns" "magic_dns"])
+            (mkAliasOptionModule ["dns_config" "nameservers"] ["dns" "nameservers" "global"])
+          ];
+
           options = {
-            server_url = mkOption {
-              type = types.str;
+            server_url = lib.mkOption {
+              type = lib.types.str;
               default = "http://127.0.0.1:8080";
               description = ''
                 The url clients will connect to.
@@ -93,69 +107,67 @@ in
               example = "https://myheadscale.example.com:443";
             };
 
-            noise.private_key_path = mkOption {
-              type = types.path;
+            noise.private_key_path = lib.mkOption {
+              type = lib.types.path;
               default = "${dataDir}/noise_private.key";
               description = ''
                 Path to noise private key file, generated automatically if it does not exist.
               '';
             };
 
-            prefixes =
-              let
-                prefDesc = ''
-                  Each prefix consists of either an IPv4 or IPv6 address,
-                  and the associated prefix length, delimited by a slash.
-                  It must be within IP ranges supported by the Tailscale
-                  client - i.e., subnets of 100.64.0.0/10 and fd7a:115c:a1e0::/48.
-                '';
-              in
-              {
-                v4 = mkOption {
-                  type = types.str;
-                  default = "100.64.0.0/10";
-                  description = prefDesc;
-                };
+            prefixes = let
+              prefDesc = ''
+                Each prefix consists of either an IPv4 or IPv6 address,
+                and the associated prefix length, delimited by a slash.
+                It must be within IP ranges supported by the Tailscale
+                client - i.e., subnets of 100.64.0.0/10 and fd7a:115c:a1e0::/48.
+              '';
+            in {
+              v4 = lib.mkOption {
+                type = lib.types.str;
+                default = "100.64.0.0/10";
+                description = prefDesc;
+              };
 
-                v6 = mkOption {
-                  type = types.str;
-                  default = "fd7a:115c:a1e0::/48";
-                  description = prefDesc;
-                };
+              v6 = lib.mkOption {
+                type = lib.types.str;
+                default = "fd7a:115c:a1e0::/48";
+                description = prefDesc;
+              };
 
-                allocation = mkOption {
-                  type = types.enum [ "sequential" "random" ];
-                  example = "random";
-                  default = "sequential";
-                  description = ''
-                    Strategy used for allocation of IPs to nodes, available options:
-                    - sequential (default): assigns the next free IP from the previous given IP.
-                    - random: assigns the next free IP from a pseudo-random IP generator (crypto/rand).
-                  '';
-                };
+              allocation = lib.mkOption {
+                type = lib.types.enum ["sequential" "random"];
+                example = "random";
+                default = "sequential";
+                description = ''
+                  Strategy used for allocation of IPs to nodes, available options:
+                  - sequential (default): assigns the next free IP from the previous given IP.
+                  - random: assigns the next free IP from a pseudo-random IP generator (crypto/rand).
+                '';
               };
+            };
 
             derp = {
-              urls = mkOption {
-                type = types.listOf types.str;
-                default = [ "https://controlplane.tailscale.com/derpmap/default" ];
+              urls = lib.mkOption {
+                type = lib.types.listOf lib.types.str;
+                default = ["https://controlplane.tailscale.com/derpmap/default"];
                 description = ''
                   List of urls containing DERP maps.
                   See [How Tailscale works](https://tailscale.com/blog/how-tailscale-works/) for more information on DERP maps.
                 '';
               };
 
-              paths = mkOption {
-                type = types.listOf types.path;
-                default = [ ];
+              paths = lib.mkOption {
+                type = lib.types.listOf lib.types.path;
+                default = [];
                 description = ''
                   List of file paths containing DERP maps.
                   See [How Tailscale works](https://tailscale.com/blog/how-tailscale-works/) for more information on DERP maps.
                 '';
               };
 
-              auto_update_enable = mkOption {
-                type = types.bool;
+              auto_update_enable = lib.mkOption {
+                type = lib.types.bool;
                 default = true;
                 description = ''
                   Whether to automatically update DERP maps on a set frequency.
@@ -163,8 +175,8 @@ in
                 example = false;
               };
 
-              update_frequency = mkOption {
-                type = types.str;
+              update_frequency = lib.mkOption {
+                type = lib.types.str;
                 default = "24h";
                 description = ''
                   Frequency to update DERP maps.
@@ -181,8 +193,8 @@ in
               };
             };
 
-            ephemeral_node_inactivity_timeout = mkOption {
-              type = types.str;
+            ephemeral_node_inactivity_timeout = lib.mkOption {
+              type = lib.types.str;
               default = "30m";
               description = ''
                 Time before an inactive ephemeral node is deleted.
@@ -191,8 +203,8 @@ in
             };
 
             database = {
-              type = mkOption {
-                type = types.enum [ "sqlite" "sqlite3" "postgres" ];
+              type = lib.mkOption {
+                type = lib.types.enum ["sqlite" "sqlite3" "postgres"];
                 example = "postgres";
                 default = "sqlite";
                 description = ''
@@ -203,14 +215,14 @@ in
               };
 
               sqlite = {
-                path = mkOption {
-                  type = types.nullOr types.str;
+                path = lib.mkOption {
+                  type = lib.types.nullOr lib.types.str;
                   default = "${dataDir}/db.sqlite";
                   description = "Path to the sqlite3 database file.";
                 };
 
-                write_ahead_log = mkOption {
-                  type = types.bool;
+                write_ahead_log = lib.mkOption {
+                  type = lib.types.bool;
                   default = true;
                   description = ''
                     Enable WAL mode for SQLite. This is recommended for production environments.
@@ -221,36 +233,36 @@ in
               };
 
               postgres = {
-                host = mkOption {
-                  type = types.nullOr types.str;
+                host = lib.mkOption {
+                  type = lib.types.nullOr lib.types.str;
                   default = null;
                   example = "127.0.0.1";
                   description = "Database host address.";
                 };
 
-                port = mkOption {
-                  type = types.nullOr types.port;
+                port = lib.mkOption {
+                  type = lib.types.nullOr lib.types.port;
                   default = null;
                   example = 3306;
                   description = "Database host port.";
                 };
 
-                name = mkOption {
-                  type = types.nullOr types.str;
+                name = lib.mkOption {
+                  type = lib.types.nullOr lib.types.str;
                   default = null;
                   example = "headscale";
                   description = "Database name.";
                 };
 
-                user = mkOption {
-                  type = types.nullOr types.str;
+                user = lib.mkOption {
+                  type = lib.types.nullOr lib.types.str;
                   default = null;
                   example = "headscale";
                   description = "Database user.";
                 };
 
-                password_file = mkOption {
-                  type = types.nullOr types.path;
+                password_file = lib.mkOption {
+                  type = lib.types.nullOr lib.types.path;
                   default = null;
                   example = "/run/keys/headscale-dbpassword";
                   description = ''
@@ -262,8 +274,8 @@ in
             };
 
             log = {
-              level = mkOption {
-                type = types.str;
+              level = lib.mkOption {
+                type = lib.types.str;
                 default = "info";
                 description = ''
                   headscale log level.
@@ -271,8 +283,8 @@ in
                 example = "debug";
               };
 
-              format = mkOption {
-                type = types.str;
+              format = lib.mkOption {
+                type = lib.types.str;
                 default = "text";
                 description = ''
                   headscale log format.
@@ -282,8 +294,8 @@ in
             };
 
             dns = {
-              magic_dns = mkOption {
-                type = types.bool;
+              magic_dns = lib.mkOption {
+                type = lib.types.bool;
                 default = true;
                 description = ''
                   Whether to use [MagicDNS](https://tailscale.com/kb/1081/magicdns/).
@@ -292,8 +304,8 @@ in
                 example = false;
               };
 
-              base_domain = mkOption {
-                type = types.str;
+              base_domain = lib.mkOption {
+                type = lib.types.str;
                 default = "";
                 description = ''
                   Defines the base domain to create the hostnames for MagicDNS.
@@ -305,28 +317,28 @@ in
               };
 
               nameservers = {
-                global = mkOption {
-                  type = types.listOf types.str;
-                  default = [ ];
+                global = lib.mkOption {
+                  type = lib.types.listOf lib.types.str;
+                  default = [];
                   description = ''
                     List of nameservers to pass to Tailscale clients.
                   '';
                 };
               };
 
-              search_domains = mkOption {
-                type = types.listOf types.str;
-                default = [ ];
+              search_domains = lib.mkOption {
+                type = lib.types.listOf lib.types.str;
+                default = [];
                 description = ''
                   Search domains to inject to Tailscale clients.
                 '';
-                example = [ "mydomain.internal" ];
+                example = ["mydomain.internal"];
               };
             };
 
             oidc = {
-              issuer = mkOption {
-                type = types.str;
+              issuer = lib.mkOption {
+                type = lib.types.str;
                 default = "";
                 description = ''
                   URL to OpenID issuer.
@@ -334,33 +346,33 @@ in
                 example = "https://openid.example.com";
               };
 
-              client_id = mkOption {
-                type = types.str;
+              client_id = lib.mkOption {
+                type = lib.types.str;
                 default = "";
                 description = ''
                   OpenID Connect client ID.
                 '';
               };
 
-              client_secret_path = mkOption {
-                type = types.nullOr types.str;
+              client_secret_path = lib.mkOption {
+                type = lib.types.nullOr lib.types.str;
                 default = null;
                 description = ''
                   Path to OpenID Connect client secret file. Expands environment variables in format ''${VAR}.
                 '';
               };
 
-              scope = mkOption {
-                type = types.listOf types.str;
-                default = [ "openid" "profile" "email" ];
+              scope = lib.mkOption {
+                type = lib.types.listOf lib.types.str;
+                default = ["openid" "profile" "email"];
                 description = ''
                   Scopes used in the OIDC flow.
                 '';
               };
 
-              extra_params = mkOption {
-                type = types.attrsOf types.str;
-                default = { };
+              extra_params = lib.mkOption {
+                type = lib.types.attrsOf lib.types.str;
+                default = {};
                 description = ''
                   Custom query parameters to send with the Authorize Endpoint request.
                 '';
@@ -369,27 +381,27 @@ in
                 };
               };
 
-              allowed_domains = mkOption {
-                type = types.listOf types.str;
-                default = [ ];
+              allowed_domains = lib.mkOption {
+                type = lib.types.listOf lib.types.str;
+                default = [];
                 description = ''
                   Allowed principal domains. if an authenticated user's domain
                   is not in this list authentication request will be rejected.
                 '';
-                example = [ "example.com" ];
+                example = ["example.com"];
               };
 
-              allowed_users = mkOption {
-                type = types.listOf types.str;
-                default = [ ];
+              allowed_users = lib.mkOption {
+                type = lib.types.listOf lib.types.str;
+                default = [];
                 description = ''
                   Users allowed to authenticate even if not in allowedDomains.
                 '';
-                example = [ "alice@example.com" ];
+                example = ["alice@example.com"];
               };
 
-              strip_email_domain = mkOption {
-                type = types.bool;
+              strip_email_domain = lib.mkOption {
+                type = lib.types.bool;
                 default = true;
                 description = ''
                   Whether the domain part of the email address should be removed when generating namespaces.
@@ -397,16 +409,16 @@ in
               };
             };
 
-            tls_letsencrypt_hostname = mkOption {
-              type = types.nullOr types.str;
+            tls_letsencrypt_hostname = lib.mkOption {
+              type = lib.types.nullOr lib.types.str;
               default = "";
               description = ''
                 Domain name to request a TLS certificate for.
               '';
             };
 
-            tls_letsencrypt_challenge_type = mkOption {
-              type = types.enum [ "TLS-ALPN-01" "HTTP-01" ];
+            tls_letsencrypt_challenge_type = lib.mkOption {
+              type = lib.types.enum ["TLS-ALPN-01" "HTTP-01"];
               default = "HTTP-01";
               description = ''
                 Type of ACME challenge to use, currently supported types:
@@ -414,8 +426,8 @@ in
               '';
             };
 
-            tls_letsencrypt_listen = mkOption {
-              type = types.nullOr types.str;
+            tls_letsencrypt_listen = lib.mkOption {
+              type = lib.types.nullOr lib.types.str;
               default = ":http";
               description = ''
                 When HTTP-01 challenge is chosen, letsencrypt must set up a
@@ -424,16 +436,16 @@ in
               '';
             };
 
-            tls_cert_path = mkOption {
-              type = types.nullOr types.path;
+            tls_cert_path = lib.mkOption {
+              type = lib.types.nullOr lib.types.path;
               default = null;
               description = ''
                 Path to already created certificate.
               '';
             };
 
-            tls_key_path = mkOption {
-              type = types.nullOr types.path;
+            tls_key_path = lib.mkOption {
+              type = lib.types.nullOr lib.types.path;
               default = null;
               description = ''
                 Path to key for already created certificate.
@@ -441,8 +453,8 @@ in
             };
 
             policy = {
-              mode = mkOption {
-                type = types.enum [ "file" "database" ];
+              mode = lib.mkOption {
+                type = lib.types.enum ["file" "database"];
                 default = "file";
                 description = ''
                   The mode can be "file" or "database" that defines
@@ -450,8 +462,8 @@ in
                 '';
               };
 
-              path = mkOption {
-                type = types.nullOr types.path;
+              path = lib.mkOption {
+                type = lib.types.nullOr lib.types.path;
                 default = null;
                 description = ''
                   If the mode is set to "file", the path to a
@@ -465,50 +477,33 @@ in
     };
   };
 
-  imports = [
-    (mkRenamedOptionModule [ "services" "headscale" "serverUrl" ] [ "services" "headscale" "settings" "server_url" ])
-    (mkRenamedOptionModule [ "services" "headscale" "derp" "urls" ] [ "services" "headscale" "settings" "derp" "urls" ])
-    (mkRenamedOptionModule [ "services" "headscale" "derp" "paths" ] [ "services" "headscale" "settings" "derp" "paths" ])
-    (mkRenamedOptionModule [ "services" "headscale" "derp" "autoUpdate" ] [ "services" "headscale" "settings" "derp" "auto_update_enable" ])
-    (mkRenamedOptionModule [ "services" "headscale" "derp" "updateFrequency" ] [ "services" "headscale" "settings" "derp" "update_frequency" ])
-    (mkRenamedOptionModule [ "services" "headscale" "ephemeralNodeInactivityTimeout" ] [ "services" "headscale" "settings" "ephemeral_node_inactivity_timeout" ])
-
-    # (mkRenamedOptionModule ["services" "headscale" "settings" "db_type"] ["services" "headscale" "settings" "database" "type"])
-    # (mkRenamedOptionModule ["services" "headscale" "settings" "db_path"] ["services" "headscale" "settings" "database" "sqlite" "path"])
-    # (mkRenamedOptionModule ["services" "headscale" "settings" "db_host"] ["services" "headscale" "settings" "database" "postgres" "host"])
-    # (mkRenamedOptionModule ["services" "headscale" "settings" "db_port"] ["services" "headscale" "settings" "database" "postgres" "port"])
-    # (mkRenamedOptionModule ["services" "headscale" "settings" "db_name"] ["services" "headscale" "settings" "database" "postgres" "name"])
-    # (mkRenamedOptionModule ["services" "headscale" "settings" "db_user"] ["services" "headscale" "settings" "database" "postgres" "user"])
-    # (mkRenamedOptionModule ["services" "headscale" "settings" "db_password_file"] ["services" "headscale" "settings" "database" "postgres" "password_file"])
-
-    (mkRenamedOptionModule [ "services" "headscale" "logLevel" ] [ "services" "headscale" "settings" "log" "level" ])
-
-    # (mkRenamedOptionModule ["services" "headscale" "settings" "dns_config" "nameservers"] ["services" "headscale" "settings" "dns" "nameservers" "global"])
-    # (mkRenamedOptionModule ["services" "headscale" "settings" "dns_config" "domains"] ["services" "headscale" "settings" "dns" "search_domains"])
-    # (mkRenamedOptionModule ["services" "headscale" "settings" "dns_config" "magic_dns"] ["services" "headscale" "settings" "dns" "magic_dns"])
-    # (mkRenamedOptionModule ["services" "headscale" "settings" "dns_config" "base_domain"] ["services" "headscale" "settings" "dns" "base_domain"])
-
-    (mkRenamedOptionModule [ "services" "headscale" "openIdConnect" "issuer" ] [ "services" "headscale" "settings" "oidc" "issuer" ])
-    (mkRenamedOptionModule [ "services" "headscale" "openIdConnect" "clientId" ] [ "services" "headscale" "settings" "oidc" "client_id" ])
-    (mkRenamedOptionModule [ "services" "headscale" "openIdConnect" "clientSecretFile" ] [ "services" "headscale" "settings" "oidc" "client_secret_path" ])
-    (mkRenamedOptionModule [ "services" "headscale" "tls" "letsencrypt" "hostname" ] [ "services" "headscale" "settings" "tls_letsencrypt_hostname" ])
-    (mkRenamedOptionModule [ "services" "headscale" "tls" "letsencrypt" "challengeType" ] [ "services" "headscale" "settings" "tls_letsencrypt_challenge_type" ])
-    (mkRenamedOptionModule [ "services" "headscale" "tls" "letsencrypt" "httpListen" ] [ "services" "headscale" "settings" "tls_letsencrypt_listen" ])
-    (mkRenamedOptionModule [ "services" "headscale" "tls" "certFile" ] [ "services" "headscale" "settings" "tls_cert_path" ])
-    (mkRenamedOptionModule [ "services" "headscale" "tls" "keyFile" ] [ "services" "headscale" "settings" "tls_key_path" ])
-
-    # (mkRenamedOptionModule ["services" "headscale" "settings" "acl_policy_path"] ["services" "headscale" "settings" "policy" "path"])
-
-    (mkRemovedOptionModule [ "services" "headscale" "openIdConnect" "domainMap" ] ''
+  imports = with lib; [
+    (mkRenamedOptionModule ["services" "headscale" "derp" "autoUpdate"] ["services" "headscale" "settings" "derp" "auto_update_enable"])
+    (mkRenamedOptionModule ["services" "headscale" "derp" "paths"] ["services" "headscale" "settings" "derp" "paths"])
+    (mkRenamedOptionModule ["services" "headscale" "derp" "updateFrequency"] ["services" "headscale" "settings" "derp" "update_frequency"])
+    (mkRenamedOptionModule ["services" "headscale" "derp" "urls"] ["services" "headscale" "settings" "derp" "urls"])
+    (mkRenamedOptionModule ["services" "headscale" "ephemeralNodeInactivityTimeout"] ["services" "headscale" "settings" "ephemeral_node_inactivity_timeout"])
+    (mkRenamedOptionModule ["services" "headscale" "logLevel"] ["services" "headscale" "settings" "log" "level"])
+    (mkRenamedOptionModule ["services" "headscale" "openIdConnect" "clientId"] ["services" "headscale" "settings" "oidc" "client_id"])
+    (mkRenamedOptionModule ["services" "headscale" "openIdConnect" "clientSecretFile"] ["services" "headscale" "settings" "oidc" "client_secret_path"])
+    (mkRenamedOptionModule ["services" "headscale" "openIdConnect" "issuer"] ["services" "headscale" "settings" "oidc" "issuer"])
+    (mkRenamedOptionModule ["services" "headscale" "serverUrl"] ["services" "headscale" "settings" "server_url"])
+    (mkRenamedOptionModule ["services" "headscale" "tls" "certFile"] ["services" "headscale" "settings" "tls_cert_path"])
+    (mkRenamedOptionModule ["services" "headscale" "tls" "keyFile"] ["services" "headscale" "settings" "tls_key_path"])
+    (mkRenamedOptionModule ["services" "headscale" "tls" "letsencrypt" "challengeType"] ["services" "headscale" "settings" "tls_letsencrypt_challenge_type"])
+    (mkRenamedOptionModule ["services" "headscale" "tls" "letsencrypt" "hostname"] ["services" "headscale" "settings" "tls_letsencrypt_hostname"])
+    (mkRenamedOptionModule ["services" "headscale" "tls" "letsencrypt" "httpListen"] ["services" "headscale" "settings" "tls_letsencrypt_listen"])
+
+    (mkRemovedOptionModule ["services" "headscale" "openIdConnect" "domainMap"] ''
       Headscale no longer uses domain_map. If you're using an old version of headscale you can still set this option via services.headscale.settings.oidc.domain_map.
     '')
   ];
 
-  config = mkIf cfg.enable {
-    services.headscale.settings = mkMerge [
+  config = lib.mkIf cfg.enable {
+    services.headscale.settings = lib.mkMerge [
       cliConfig
       {
-        listen_addr = mkDefault "${cfg.address}:${toString cfg.port}";
+        listen_addr = lib.mkDefault "${cfg.address}:${toString cfg.port}";
 
         tls_letsencrypt_cache_dir = "${dataDir}/.cache";
       }
@@ -519,12 +514,12 @@ in
       # to talk to the server instance.
       etc."headscale/config.yaml".source = cliConfigFile;
 
-      systemPackages = [ cfg.package ];
+      systemPackages = [cfg.package];
     };
 
-    users.groups.headscale = mkIf (cfg.group == "headscale") { };
+    users.groups.headscale = lib.mkIf (cfg.group == "headscale") {};
 
-    users.users.headscale = mkIf (cfg.user == "headscale") {
+    users.users.headscale = lib.mkIf (cfg.user == "headscale") {
       description = "headscale user";
       home = dataDir;
       group = cfg.group;
@@ -533,65 +528,63 @@ in
 
     systemd.services.headscale = {
       description = "headscale coordination server for Tailscale";
-      wants = [ "network-online.target" ];
-      after = [ "network-online.target" ];
-      wantedBy = [ "multi-user.target" ];
+      wants = ["network-online.target"];
+      after = ["network-online.target"];
+      wantedBy = ["multi-user.target"];
 
       script = ''
-        ${optionalString (cfg.settings.database.postgres.password_file != null) ''
-          export HEADSCALE_DATABASE_POSTGRES_PASS="$(head -n1 ${escapeShellArg cfg.settings.database.postgres.password_file})"
+        ${lib.optionalString (cfg.settings.database.postgres.password_file != null) ''
+          export HEADSCALE_DATABASE_POSTGRES_PASS="$(head -n1 ${lib.escapeShellArg cfg.settings.database.postgres.password_file})"
         ''}
 
         exec ${lib.getExe cfg.package} serve --config ${configFile}
       '';
 
-      serviceConfig =
-        let
-          capabilityBoundingSet = [ "CAP_CHOWN" ] ++ optional (cfg.port < 1024) "CAP_NET_BIND_SERVICE";
-        in
-        {
-          Restart = "always";
-          Type = "simple";
-          User = cfg.user;
-          Group = cfg.group;
-
-          # Hardening options
-          RuntimeDirectory = "headscale";
-          # Allow headscale group access so users can be added and use the CLI.
-          RuntimeDirectoryMode = "0750";
-
-          StateDirectory = "headscale";
-          StateDirectoryMode = "0750";
-
-          ProtectSystem = "strict";
-          ProtectHome = true;
-          PrivateTmp = true;
-          PrivateDevices = true;
-          ProtectKernelTunables = true;
-          ProtectControlGroups = true;
-          RestrictSUIDSGID = true;
-          PrivateMounts = true;
-          ProtectKernelModules = true;
-          ProtectKernelLogs = true;
-          ProtectHostname = true;
-          ProtectClock = true;
-          ProtectProc = "invisible";
-          ProcSubset = "pid";
-          RestrictNamespaces = true;
-          RemoveIPC = true;
-          UMask = "0077";
-
-          CapabilityBoundingSet = capabilityBoundingSet;
-          AmbientCapabilities = capabilityBoundingSet;
-          NoNewPrivileges = true;
-          LockPersonality = true;
-          RestrictRealtime = true;
-          SystemCallFilter = [ "@system-service" "~@privileged" "@chown" ];
-          SystemCallArchitectures = "native";
-          RestrictAddressFamilies = "AF_INET AF_INET6 AF_UNIX";
-        };
+      serviceConfig = let
+        capabilityBoundingSet = ["CAP_CHOWN"] ++ lib.optional (cfg.port < 1024) "CAP_NET_BIND_SERVICE";
+      in {
+        Restart = "always";
+        Type = "simple";
+        User = cfg.user;
+        Group = cfg.group;
+
+        # Hardening options
+        RuntimeDirectory = "headscale";
+        # Allow headscale group access so users can be added and use the CLI.
+        RuntimeDirectoryMode = "0750";
+
+        StateDirectory = "headscale";
+        StateDirectoryMode = "0750";
+
+        ProtectSystem = "strict";
+        ProtectHome = true;
+        PrivateTmp = true;
+        PrivateDevices = true;
+        ProtectKernelTunables = true;
+        ProtectControlGroups = true;
+        RestrictSUIDSGID = true;
+        PrivateMounts = true;
+        ProtectKernelModules = true;
+        ProtectKernelLogs = true;
+        ProtectHostname = true;
+        ProtectClock = true;
+        ProtectProc = "invisible";
+        ProcSubset = "pid";
+        RestrictNamespaces = true;
+        RemoveIPC = true;
+        UMask = "0077";
+
+        CapabilityBoundingSet = capabilityBoundingSet;
+        AmbientCapabilities = capabilityBoundingSet;
+        NoNewPrivileges = true;
+        LockPersonality = true;
+        RestrictRealtime = true;
+        SystemCallFilter = ["@system-service" "~@privileged" "@chown"];
+        SystemCallArchitectures = "native";
+        RestrictAddressFamilies = "AF_INET AF_INET6 AF_UNIX";
+      };
     };
   };
 
-  meta.maintainers = with maintainers; [ kradalby misterio77 ];
+  meta.maintainers = with lib.maintainers; [kradalby misterio77];
 }
