From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/services.mailman: remove `with lib;`
Date: Sat, 24 Aug 2024 21:20:42 +0000
Message-ID: <337092.patch.0c91ea6ec1a6@nixpkgs.nixlore.dev>
In-Reply-To: <337092@nixpkgs.nixlore.dev>
References: <337092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337092/commits/0c91ea6ec1a6b3005a2aa99ca63b5e4455416427
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/mail/mailman.nix | 152 ++++++++++++------------
 1 file changed, 74 insertions(+), 78 deletions(-)

diff --git a/nixos/modules/services/mail/mailman.nix b/nixos/modules/services/mail/mailman.nix
index b55a7422702f..75b08bb0593b 100644
--- a/nixos/modules/services/mail/mailman.nix
+++ b/nixos/modules/services/mail/mailman.nix
@@ -1,7 +1,4 @@
 { config, pkgs, lib, ... }:
-
-with lib;
-
 let
 
   cfg = config.services.mailman;
@@ -44,7 +41,7 @@ let
     transport_file_type: hash
   '';
 
-  mailmanCfg = lib.generators.toINI {} (recursiveUpdate cfg.settings {
+  mailmanCfg = lib.generators.toINI {} (lib.recursiveUpdate cfg.settings {
     webservice.admin_pass = "#NIXOS_MAILMAN_REST_API_PASS_SECRET#";
   });
 
@@ -68,15 +65,15 @@ in {
   ###### interface
 
   imports = [
-    (mkRenamedOptionModule [ "services" "mailman" "hyperkittyBaseUrl" ]
+    (lib.mkRenamedOptionModule [ "services" "mailman" "hyperkittyBaseUrl" ]
       [ "services" "mailman" "hyperkitty" "baseUrl" ])
 
-    (mkRemovedOptionModule [ "services" "mailman" "hyperkittyApiKey" ] ''
+    (lib.mkRemovedOptionModule [ "services" "mailman" "hyperkittyApiKey" ] ''
       The Hyperkitty API key is now generated on first run, and not
       stored in the world-readable Nix store.  To continue using
       Hyperkitty, you must set services.mailman.hyperkitty.enable = true.
     '')
-    (mkRemovedOptionModule [ "services" "mailman" "package" ] ''
+    (lib.mkRemovedOptionModule [ "services" "mailman" "package" ] ''
       Didn't have an effect for several years.
     '')
   ];
@@ -85,38 +82,38 @@ in {
 
     services.mailman = {
 
-      enable = mkOption {
-        type = types.bool;
+      enable = lib.mkOption {
+        type = lib.types.bool;
         default = false;
         description = "Enable Mailman on this host. Requires an active MTA on the host (e.g. Postfix).";
       };
 
       ldap = {
-        enable = mkEnableOption "LDAP auth";
-        serverUri = mkOption {
-          type = types.str;
+        enable = lib.mkEnableOption "LDAP auth";
+        serverUri = lib.mkOption {
+          type = lib.types.str;
           example = "ldaps://ldap.host";
           description = ''
             LDAP host to connect against.
           '';
         };
-        bindDn = mkOption {
-          type = types.str;
+        bindDn = lib.mkOption {
+          type = lib.types.str;
           example = "cn=root,dc=nixos,dc=org";
           description = ''
             Service account to bind against.
           '';
         };
-        bindPasswordFile = mkOption {
-          type = types.str;
+        bindPasswordFile = lib.mkOption {
+          type = lib.types.str;
           example = "/run/secrets/ldap-bind";
           description = ''
             Path to the file containing the bind password of the service account
             defined by [](#opt-services.mailman.ldap.bindDn).
           '';
         };
-        superUserGroup = mkOption {
-          type = types.nullOr types.str;
+        superUserGroup = lib.mkOption {
+          type = lib.types.nullOr lib.types.str;
           default = null;
           example = "cn=admin,ou=groups,dc=nixos,dc=org";
           description = ''
@@ -124,15 +121,15 @@ in {
           '';
         };
         userSearch = {
-          query = mkOption {
-            type = types.str;
+          query = lib.mkOption {
+            type = lib.types.str;
             example = "(&(objectClass=inetOrgPerson)(|(uid=%(user)s)(mail=%(user)s)))";
             description = ''
               Query to find a user in the LDAP database.
             '';
           };
-          ou = mkOption {
-            type = types.str;
+          ou = lib.mkOption {
+            type = lib.types.str;
             example = "ou=users,dc=nixos,dc=org";
             description = ''
               Organizational unit to look up a user.
@@ -140,27 +137,27 @@ in {
           };
         };
         groupSearch = {
-          type = mkOption {
-            type = types.enum [
+          type = lib.mkOption {
+            type = lib.types.enum [
               "posixGroup" "groupOfNames" "memberDNGroup" "nestedMemberDNGroup" "nestedGroupOfNames"
               "groupOfUniqueNames" "nestedGroupOfUniqueNames" "activeDirectoryGroup" "nestedActiveDirectoryGroup"
               "organizationalRoleGroup" "nestedOrganizationalRoleGroup"
             ];
             default = "posixGroup";
-            apply = v: "${toUpper (substring 0 1 v)}${substring 1 (stringLength v) v}Type";
+            apply = v: "${lib.toUpper (lib.substring 0 1 v)}${lib.substring 1 (lib.stringLength v) v}Type";
             description = ''
               Type of group to perform a group search against.
             '';
           };
-          query = mkOption {
-            type = types.str;
+          query = lib.mkOption {
+            type = lib.types.str;
             example = "(objectClass=groupOfNames)";
             description = ''
               Query to find a group associated to a user in the LDAP database.
             '';
           };
-          ou = mkOption {
-            type = types.str;
+          ou = lib.mkOption {
+            type = lib.types.str;
             example = "ou=groups,dc=nixos,dc=org";
             description = ''
               Organizational unit to look up a group.
@@ -168,30 +165,30 @@ in {
           };
         };
         attrMap = {
-          username = mkOption {
+          username = lib.mkOption {
             default = "uid";
-            type = types.str;
+            type = lib.types.str;
             description = ''
               LDAP-attribute that corresponds to the `username`-attribute in mailman.
             '';
           };
-          firstName = mkOption {
+          firstName = lib.mkOption {
             default = "givenName";
-            type = types.str;
+            type = lib.types.str;
             description = ''
               LDAP-attribute that corresponds to the `firstName`-attribute in mailman.
             '';
           };
-          lastName = mkOption {
+          lastName = lib.mkOption {
             default = "sn";
-            type = types.str;
+            type = lib.types.str;
             description = ''
               LDAP-attribute that corresponds to the `lastName`-attribute in mailman.
             '';
           };
-          email = mkOption {
+          email = lib.mkOption {
             default = "mail";
-            type = types.str;
+            type = lib.types.str;
             description = ''
               LDAP-attribute that corresponds to the `email`-attribute in mailman.
             '';
@@ -199,8 +196,8 @@ in {
         };
       };
 
-      enablePostfix = mkOption {
-        type = types.bool;
+      enablePostfix = lib.mkOption {
+        type = lib.types.bool;
         default = true;
         example = false;
         description = ''
@@ -213,8 +210,8 @@ in {
         '';
       };
 
-      siteOwner = mkOption {
-        type = types.str;
+      siteOwner = lib.mkOption {
+        type = lib.types.str;
         example = "postmaster@example.org";
         description = ''
           Certain messages that must be delivered to a human, but which can't
@@ -223,8 +220,8 @@ in {
         '';
       };
 
-      webHosts = mkOption {
-        type = types.listOf types.str;
+      webHosts = lib.mkOption {
+        type = lib.types.listOf lib.types.str;
         default = [];
         description = ''
           The list of hostnames and/or IP addresses from which the Mailman Web
@@ -235,60 +232,60 @@ in {
         '';
       };
 
-      webUser = mkOption {
-        type = types.str;
+      webUser = lib.mkOption {
+        type = lib.types.str;
         default = "mailman-web";
         description = ''
           User to run mailman-web as
         '';
       };
 
-      webSettings = mkOption {
-        type = types.attrs;
+      webSettings = lib.mkOption {
+        type = lib.types.attrs;
         default = {};
         description = ''
           Overrides for the default mailman-web Django settings.
         '';
       };
 
-      restApiPassFile = mkOption {
+      restApiPassFile = lib.mkOption {
         default = null;
-        type = types.nullOr types.str;
+        type = lib.types.nullOr lib.types.str;
         description = ''
           Path to the file containing the value for `MAILMAN_REST_API_PASS`.
         '';
       };
 
       serve = {
-        enable = mkEnableOption "automatic nginx and uwsgi setup for mailman-web";
+        enable = lib.mkEnableOption "automatic nginx and uwsgi setup for mailman-web";
 
-        virtualRoot = mkOption {
+        virtualRoot = lib.mkOption {
           default = "/";
           example = lib.literalExpression "/lists";
-          type = types.str;
+          type = lib.types.str;
           description = ''
             Path to mount the mailman-web django application on.
           '';
         };
       };
 
-      extraPythonPackages = mkOption {
+      extraPythonPackages = lib.mkOption {
         description = "Packages to add to the python environment used by mailman and mailman-web";
-        type = types.listOf types.package;
+        type = lib.types.listOf lib.types.package;
         default = [];
       };
 
-      settings = mkOption {
+      settings = lib.mkOption {
         description = "Settings for mailman.cfg";
-        type = types.attrsOf (types.attrsOf types.str);
+        type = lib.types.attrsOf (lib.types.attrsOf lib.types.str);
         default = {};
       };
 
       hyperkitty = {
-        enable = mkEnableOption "the Hyperkitty archiver for Mailman";
+        enable = lib.mkEnableOption "the Hyperkitty archiver for Mailman";
 
-        baseUrl = mkOption {
-          type = types.str;
+        baseUrl = lib.mkOption {
+          type = lib.types.str;
           default = "http://localhost:18507/archives/";
           description = ''
             Where can Mailman connect to Hyperkitty's internal API, preferably on
@@ -302,7 +299,7 @@ in {
 
   ###### implementation
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
 
     services.mailman.settings = {
       mailman.site_owner = lib.mkDefault cfg.siteOwner;
@@ -336,14 +333,13 @@ in {
       inherit (config.services) postfix;
 
       requirePostfixHash = optionPath: dataFile:
-        with lib;
         let
           expected = "hash:/var/lib/mailman/data/${dataFile}";
-          value = attrByPath optionPath [] postfix;
+          value = lib.attrByPath optionPath [] postfix;
         in
-          { assertion = postfix.enable -> isList value && elem expected value;
+          { assertion = postfix.enable -> lib.isList value && lib.elem expected value;
             message = ''
-              services.postfix.${concatStringsSep "." optionPath} must contain
+              services.postfix.${lib.concatStringsSep "." optionPath} must contain
               "${expected}".
               See <https://mailman.readthedocs.io/en/latest/src/mailman/docs/mta.html>.
             '';
@@ -408,7 +404,7 @@ in {
           config.read_file(f)
           MAILMAN_REST_API_PASS = config['webservice']['admin_pass']
 
-      ${optionalString (cfg.ldap.enable) ''
+      ${lib.optionalString (cfg.ldap.enable) ''
         import ldap
         from django_auth_ldap.config import LDAPSearch, ${cfg.ldap.groupSearch.type}
         AUTH_LDAP_SERVER_URI = "${cfg.ldap.serverUri}"
@@ -421,11 +417,11 @@ in {
         AUTH_LDAP_GROUP_SEARCH = LDAPSearch("${cfg.ldap.groupSearch.ou}",
             ldap.SCOPE_SUBTREE, "${cfg.ldap.groupSearch.query}")
         AUTH_LDAP_USER_ATTR_MAP = {
-          ${concatStrings (flip mapAttrsToList cfg.ldap.attrMap (key: value: ''
+          ${lib.concatStrings (lib.flip lib.mapAttrsToList cfg.ldap.attrMap (key: value: ''
             "${key}": "${value}",
           ''))}
         }
-        ${optionalString (cfg.ldap.superUserGroup != null) ''
+        ${lib.optionalString (cfg.ldap.superUserGroup != null) ''
           AUTH_LDAP_USER_FLAGS_BY_GROUP = {
             "is_superuser": "${cfg.ldap.superUserGroup}"
           }
@@ -437,15 +433,15 @@ in {
       ''}
     '';
 
-    services.nginx = mkIf (cfg.serve.enable && cfg.webHosts != []) {
-      enable = mkDefault true;
+    services.nginx = lib.mkIf (cfg.serve.enable && cfg.webHosts != []) {
+      enable = lib.mkDefault true;
       virtualHosts = lib.genAttrs cfg.webHosts (webHost: {
         locations = {
           ${cfg.serve.virtualRoot}.extraConfig = "uwsgi_pass unix:/run/mailman-web.socket;";
-          "${removeSuffix "/" cfg.serve.virtualRoot}/static/".alias = webSettings.STATIC_ROOT + "/";
+          "${lib.removeSuffix "/" cfg.serve.virtualRoot}/static/".alias = webSettings.STATIC_ROOT + "/";
         };
       });
-      proxyTimeout = mkDefault "120s";
+      proxyTimeout = lib.mkDefault "120s";
     };
 
     environment.systemPackages = [ (pkgs.buildEnv {
@@ -483,7 +479,7 @@ in {
           ++ lib.optional cfg.enablePostfix "postfix-setup.service"
           ++ lib.optional withPostgresql "postgresql.service";
         restartTriggers = [ mailmanCfgFile ];
-        requires = optional withPostgresql "postgresql.service";
+        requires = lib.optional withPostgresql "postgresql.service";
         wantedBy = [ "multi-user.target" ];
         serviceConfig = {
           ExecStart = "${mailmanEnv}/bin/mailman start";
@@ -505,8 +501,8 @@ in {
         before = [ "mailman.service" "mailman-web-setup.service" "mailman-uwsgi.service" "hyperkitty.service" ];
         requiredBy = [ "mailman.service" "mailman-web-setup.service" "mailman-uwsgi.service" "hyperkitty.service" ];
         path = with pkgs; [ jq ];
-        after = optional withPostgresql "postgresql.service";
-        requires = optional withPostgresql "postgresql.service";
+        after = lib.optional withPostgresql "postgresql.service";
+        requires = lib.optional withPostgresql "postgresql.service";
         serviceConfig.RemainAfterExit = true;
         serviceConfig.Type = "oneshot";
         script = ''
@@ -569,7 +565,7 @@ in {
         };
       };
 
-      mailman-uwsgi = mkIf cfg.serve.enable (let
+      mailman-uwsgi = lib.mkIf cfg.serve.enable (let
         uwsgiConfig.uwsgi = {
           type = "normal";
           plugins = ["python3"];
@@ -585,9 +581,9 @@ in {
         uwsgiConfigFile = pkgs.writeText "uwsgi-mailman.json" (builtins.toJSON uwsgiConfig);
       in {
         wantedBy = ["multi-user.target"];
-        after = optional withPostgresql "postgresql.service";
+        after = lib.optional withPostgresql "postgresql.service";
         requires = ["mailman-uwsgi.socket" "mailman-web-setup.service"]
-          ++ optional withPostgresql "postgresql.service";
+          ++ lib.optional withPostgresql "postgresql.service";
         restartTriggers = [ config.environment.etc."mailman3/settings.py".source ];
         serviceConfig = {
           # Since the mailman-web settings.py obstinately creates a logs
@@ -625,7 +621,7 @@ in {
           Restart = "on-failure";
         };
       };
-    } // flip lib.mapAttrs' {
+    } // lib.flip lib.mapAttrs' {
       "minutely" = "minutely";
       "quarter_hourly" = "*:00/15";
       "hourly" = "hourly";
