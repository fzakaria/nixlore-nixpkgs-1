From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/53] nixos/services.tt-rss: remove `with lib;`
Date: Tue, 27 Aug 2024 20:59:26 +0000
Message-ID: <337799.patch.56de31d2d3f6@nixpkgs.nixlore.dev>
In-Reply-To: <337799@nixpkgs.nixlore.dev>
References: <337799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337799/commits/56de31d2d3f6c8df6e20c58be00e8d1ee513dbf0
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/tt-rss.nix | 232 ++++++++++-----------
 1 file changed, 115 insertions(+), 117 deletions(-)

diff --git a/nixos/modules/services/web-apps/tt-rss.nix b/nixos/modules/services/web-apps/tt-rss.nix
index ac67078367b2..361b1d8b93eb 100644
--- a/nixos/modules/services/web-apps/tt-rss.nix
+++ b/nixos/modules/services/web-apps/tt-rss.nix
@@ -1,6 +1,4 @@
 { config, lib, pkgs, ... }:
-
-with lib;
 let
   cfg = config.services.tt-rss;
 
@@ -20,7 +18,7 @@ let
   tt-rss-config = let
     password =
       if (cfg.database.password != null) then
-        "'${(escape ["'" "\\"] cfg.database.password)}'"
+        "'${(lib.escape ["'" "\\"] cfg.database.password)}'"
       else if (cfg.database.passwordFile != null) then
         "file_get_contents('${cfg.database.passwordFile}')"
       else
@@ -39,21 +37,21 @@ let
       putenv('TTRSS_MYSQL_CHARSET=UTF8');
 
       putenv('TTRSS_DB_TYPE=${cfg.database.type}');
-      putenv('TTRSS_DB_HOST=${optionalString (cfg.database.host != null) cfg.database.host}');
+      putenv('TTRSS_DB_HOST=${lib.optionalString (cfg.database.host != null) cfg.database.host}');
       putenv('TTRSS_DB_USER=${cfg.database.user}');
       putenv('TTRSS_DB_NAME=${cfg.database.name}');
-      putenv('TTRSS_DB_PASS=' ${optionalString (password != null) ". ${password}"});
+      putenv('TTRSS_DB_PASS=' ${lib.optionalString (password != null) ". ${password}"});
       putenv('TTRSS_DB_PORT=${toString dbPort}');
 
-      putenv('TTRSS_AUTH_AUTO_CREATE=${boolToString cfg.auth.autoCreate}');
-      putenv('TTRSS_AUTH_AUTO_LOGIN=${boolToString cfg.auth.autoLogin}');
+      putenv('TTRSS_AUTH_AUTO_CREATE=${lib.boolToString cfg.auth.autoCreate}');
+      putenv('TTRSS_AUTH_AUTO_LOGIN=${lib.boolToString cfg.auth.autoLogin}');
 
-      putenv('TTRSS_FEED_CRYPT_KEY=${escape ["'" "\\"] cfg.feedCryptKey}');
+      putenv('TTRSS_FEED_CRYPT_KEY=${lib.escape ["'" "\\"] cfg.feedCryptKey}');
 
 
-      putenv('TTRSS_SINGLE_USER_MODE=${boolToString cfg.singleUserMode}');
+      putenv('TTRSS_SINGLE_USER_MODE=${lib.boolToString cfg.singleUserMode}');
 
-      putenv('TTRSS_SIMPLE_UPDATE_MODE=${boolToString cfg.simpleUpdateMode}');
+      putenv('TTRSS_SIMPLE_UPDATE_MODE=${lib.boolToString cfg.simpleUpdateMode}');
 
       # Never check for updates - the running version of the code should
       # be controlled entirely by the version of TT-RSS active in the
@@ -69,7 +67,7 @@ let
 
       putenv('TTRSS_FORCE_ARTICLE_PURGE=${toString cfg.forceArticlePurge}');
       putenv('TTRSS_SESSION_COOKIE_LIFETIME=${toString cfg.sessionCookieLifetime}');
-      putenv('TTRSS_ENABLE_GZIP_OUTPUT=${boolToString cfg.enableGZipOutput}');
+      putenv('TTRSS_ENABLE_GZIP_OUTPUT=${lib.boolToString cfg.enableGZipOutput}');
 
       putenv('TTRSS_PLUGINS=${builtins.concatStringsSep "," cfg.plugins}');
 
@@ -77,24 +75,24 @@ let
       putenv('TTRSS_CONFIG_VERSION=${toString configVersion}');
 
 
-      putenv('TTRSS_PUBSUBHUBBUB_ENABLED=${boolToString cfg.pubSubHubbub.enable}');
+      putenv('TTRSS_PUBSUBHUBBUB_ENABLED=${lib.boolToString cfg.pubSubHubbub.enable}');
       putenv('TTRSS_PUBSUBHUBBUB_HUB=${cfg.pubSubHubbub.hub}');
 
       putenv('TTRSS_SPHINX_SERVER=${cfg.sphinx.server}');
       putenv('TTRSS_SPHINX_INDEX=${builtins.concatStringsSep "," cfg.sphinx.index}');
 
-      putenv('TTRSS_ENABLE_REGISTRATION=${boolToString cfg.registration.enable}');
+      putenv('TTRSS_ENABLE_REGISTRATION=${lib.boolToString cfg.registration.enable}');
       putenv('TTRSS_REG_NOTIFY_ADDRESS=${cfg.registration.notifyAddress}');
       putenv('TTRSS_REG_MAX_USERS=${toString cfg.registration.maxUsers}');
 
       putenv('TTRSS_SMTP_SERVER=${cfg.email.server}');
       putenv('TTRSS_SMTP_LOGIN=${cfg.email.login}');
-      putenv('TTRSS_SMTP_PASSWORD=${escape ["'" "\\"] cfg.email.password}');
+      putenv('TTRSS_SMTP_PASSWORD=${lib.escape ["'" "\\"] cfg.email.password}');
       putenv('TTRSS_SMTP_SECURE=${cfg.email.security}');
 
-      putenv('TTRSS_SMTP_FROM_NAME=${escape ["'" "\\"] cfg.email.fromName}');
-      putenv('TTRSS_SMTP_FROM_ADDRESS=${escape ["'" "\\"] cfg.email.fromAddress}');
-      putenv('TTRSS_DIGEST_SUBJECT=${escape ["'" "\\"] cfg.email.digestSubject}');
+      putenv('TTRSS_SMTP_FROM_NAME=${lib.escape ["'" "\\"] cfg.email.fromName}');
+      putenv('TTRSS_SMTP_FROM_ADDRESS=${lib.escape ["'" "\\"] cfg.email.fromAddress}');
+      putenv('TTRSS_DIGEST_SUBJECT=${lib.escape ["'" "\\"] cfg.email.digestSubject}');
 
       ${cfg.extraConfig}
   '';
@@ -103,13 +101,13 @@ let
   servedRoot = pkgs.runCommand "tt-rss-served-root" {} ''
     cp --no-preserve=mode -r ${pkgs.tt-rss} $out
     cp ${tt-rss-config} $out/config.php
-    ${optionalString (cfg.pluginPackages != []) ''
-    for plugin in ${concatStringsSep " " cfg.pluginPackages}; do
+    ${lib.optionalString (cfg.pluginPackages != []) ''
+    for plugin in ${lib.concatStringsSep " " cfg.pluginPackages}; do
     cp -r "$plugin"/* "$out/plugins.local/"
     done
     ''}
-    ${optionalString (cfg.themePackages != []) ''
-    for theme in ${concatStringsSep " " cfg.themePackages}; do
+    ${lib.optionalString (cfg.themePackages != []) ''
+    for theme in ${lib.concatStringsSep " " cfg.themePackages}; do
     cp -r "$theme"/* "$out/themes.local/"
     done
     ''}
@@ -123,26 +121,26 @@ let
 
     services.tt-rss = {
 
-      enable = mkEnableOption "tt-rss";
+      enable = lib.mkEnableOption "tt-rss";
 
-      root = mkOption {
-        type = types.path;
+      root = lib.mkOption {
+        type = lib.types.path;
         default = "/var/lib/tt-rss";
         description = ''
           Root of the application.
         '';
       };
 
-      user = mkOption {
-        type = types.str;
+      user = lib.mkOption {
+        type = lib.types.str;
         default = "tt_rss";
         description = ''
           User account under which both the update daemon and the web-application run.
         '';
       };
 
-      pool = mkOption {
-        type = types.str;
+      pool = lib.mkOption {
+        type = lib.types.str;
         default = "${poolName}";
         description = ''
           Name of existing phpfpm pool that is used to run web-application.
@@ -151,8 +149,8 @@ let
         '';
       };
 
-      virtualHost = mkOption {
-        type = types.nullOr types.str;
+      virtualHost = lib.mkOption {
+        type = lib.types.nullOr lib.types.str;
         default = "tt-rss";
         description = ''
           Name of the nginx virtualhost to use and setup. If null, do not setup any virtualhost.
@@ -160,32 +158,32 @@ let
       };
 
       database = {
-        type = mkOption {
-          type = types.enum ["pgsql" "mysql"];
+        type = lib.mkOption {
+          type = lib.types.enum ["pgsql" "mysql"];
           default = "pgsql";
           description = ''
             Database to store feeds. Supported are pgsql and mysql.
           '';
         };
 
-        host = mkOption {
-          type = types.nullOr types.str;
+        host = lib.mkOption {
+          type = lib.types.nullOr lib.types.str;
           default = null;
           description = ''
             Host of the database. Leave null to use Unix domain socket.
           '';
         };
 
-        name = mkOption {
-          type = types.str;
+        name = lib.mkOption {
+          type = lib.types.str;
           default = "tt_rss";
           description = ''
             Name of the existing database.
           '';
         };
 
-        user = mkOption {
-          type = types.str;
+        user = lib.mkOption {
+          type = lib.types.str;
           default = "tt_rss";
           description = ''
             The database user. The user must exist and has access to
@@ -193,24 +191,24 @@ let
           '';
         };
 
-        password = mkOption {
-          type = types.nullOr types.str;
+        password = lib.mkOption {
+          type = lib.types.nullOr lib.types.str;
           default = null;
           description = ''
             The database user's password.
           '';
         };
 
-        passwordFile = mkOption {
-          type = types.nullOr types.str;
+        passwordFile = lib.mkOption {
+          type = lib.types.nullOr lib.types.str;
           default = null;
           description = ''
             The database user's password.
           '';
         };
 
-        port = mkOption {
-          type = types.nullOr types.port;
+        port = lib.mkOption {
+          type = lib.types.nullOr lib.types.port;
           default = null;
           description = ''
             The database's port. If not set, the default ports will be provided (5432
@@ -218,16 +216,16 @@ let
           '';
         };
 
-        createLocally = mkOption {
-          type = types.bool;
+        createLocally = lib.mkOption {
+          type = lib.types.bool;
           default = true;
           description = "Create the database and database user locally.";
         };
       };
 
       auth = {
-        autoCreate = mkOption {
-          type = types.bool;
+        autoCreate = lib.mkOption {
+          type = lib.types.bool;
           default = true;
           description = ''
             Allow authentication modules to auto-create users in tt-rss internal
@@ -235,8 +233,8 @@ let
           '';
         };
 
-        autoLogin = mkOption {
-          type = types.bool;
+        autoLogin = lib.mkOption {
+          type = lib.types.bool;
           default = true;
           description = ''
             Automatically login user on remote or other kind of externally supplied
@@ -248,8 +246,8 @@ let
       };
 
       pubSubHubbub = {
-        hub = mkOption {
-          type = types.str;
+        hub = lib.mkOption {
+          type = lib.types.str;
           default = "";
           description = ''
             URL to a PubSubHubbub-compatible hub server. If defined, "Published
@@ -257,8 +255,8 @@ let
           '';
         };
 
-        enable = mkOption {
-          type = types.bool;
+        enable = lib.mkOption {
+          type = lib.types.bool;
           default = false;
           description = ''
             Enable client PubSubHubbub support in tt-rss. When disabled, tt-rss
@@ -268,16 +266,16 @@ let
       };
 
       sphinx = {
-        server = mkOption {
-          type = types.str;
+        server = lib.mkOption {
+          type = lib.types.str;
           default = "localhost:9312";
           description = ''
             Hostname:port combination for the Sphinx server.
           '';
         };
 
-        index = mkOption {
-          type = types.listOf types.str;
+        index = lib.mkOption {
+          type = lib.types.listOf lib.types.str;
           default = ["ttrss" "delta"];
           description = ''
             Index names in Sphinx configuration. Example configuration
@@ -287,8 +285,8 @@ let
       };
 
       registration = {
-        enable = mkOption {
-          type = types.bool;
+        enable = lib.mkOption {
+          type = lib.types.bool;
           default = false;
           description = ''
             Allow users to register themselves. Please be aware that allowing
@@ -298,16 +296,16 @@ let
           '';
         };
 
-        notifyAddress = mkOption {
-          type = types.str;
+        notifyAddress = lib.mkOption {
+          type = lib.types.str;
           default = "";
           description = ''
             Email address to send new user notifications to.
           '';
         };
 
-        maxUsers = mkOption {
-          type = types.int;
+        maxUsers = lib.mkOption {
+          type = lib.types.int;
           default = 0;
           description = ''
             Maximum amount of users which will be allowed to register on this
@@ -317,8 +315,8 @@ let
       };
 
       email = {
-        server = mkOption {
-          type = types.str;
+        server = lib.mkOption {
+          type = lib.types.str;
           default = "";
           example = "localhost:25";
           description = ''
@@ -327,24 +325,24 @@ let
           '';
         };
 
-        login = mkOption {
-          type = types.str;
+        login = lib.mkOption {
+          type = lib.types.str;
           default = "";
           description = ''
             SMTP authentication login used when sending outgoing mail.
           '';
         };
 
-        password = mkOption {
-          type = types.str;
+        password = lib.mkOption {
+          type = lib.types.str;
           default = "";
           description = ''
             SMTP authentication password used when sending outgoing mail.
           '';
         };
 
-        security = mkOption {
-          type = types.enum ["" "ssl" "tls"];
+        security = lib.mkOption {
+          type = lib.types.enum ["" "ssl" "tls"];
           default = "";
           description = ''
             Used to select a secure SMTP connection. Allowed values: ssl, tls,
@@ -352,8 +350,8 @@ let
           '';
         };
 
-        fromName = mkOption {
-          type = types.str;
+        fromName = lib.mkOption {
+          type = lib.types.str;
           default = "Tiny Tiny RSS";
           description = ''
             Name for sending outgoing mail. This applies to password reset
@@ -361,8 +359,8 @@ let
           '';
         };
 
-        fromAddress = mkOption {
-          type = types.str;
+        fromAddress = lib.mkOption {
+          type = lib.types.str;
           default = "";
           description = ''
             Address for sending outgoing mail. This applies to password reset
@@ -370,8 +368,8 @@ let
           '';
         };
 
-        digestSubject = mkOption {
-          type = types.str;
+        digestSubject = lib.mkOption {
+          type = lib.types.str;
           default = "[tt-rss] New headlines for last 24 hours";
           description = ''
             Subject line for email digests.
@@ -379,8 +377,8 @@ let
         };
       };
 
-      sessionCookieLifetime = mkOption {
-        type = types.int;
+      sessionCookieLifetime = lib.mkOption {
+        type = lib.types.int;
         default = 86400;
         description = ''
           Default lifetime of a session (e.g. login) cookie. In seconds,
@@ -388,8 +386,8 @@ let
         '';
       };
 
-      selfUrlPath = mkOption {
-        type = types.str;
+      selfUrlPath = lib.mkOption {
+        type = lib.types.str;
         description = ''
           Full URL of your tt-rss installation. This should be set to the
           location of tt-rss directory, e.g. http://example.org/tt-rss/
@@ -399,8 +397,8 @@ let
         example = "http://localhost";
       };
 
-      feedCryptKey = mkOption {
-        type = types.str;
+      feedCryptKey = lib.mkOption {
+        type = lib.types.str;
         default = "";
         description = ''
           Key used for encryption of passwords for password-protected feeds
@@ -411,8 +409,8 @@ let
         '';
       };
 
-      singleUserMode = mkOption {
-        type = types.bool;
+      singleUserMode = lib.mkOption {
+        type = lib.types.bool;
         default = false;
 
         description = ''
@@ -422,8 +420,8 @@ let
         '';
       };
 
-      simpleUpdateMode = mkOption {
-        type = types.bool;
+      simpleUpdateMode = lib.mkOption {
+        type = lib.types.bool;
         default = false;
         description = ''
           Enables fallback update mode where tt-rss tries to update feeds in
@@ -436,8 +434,8 @@ let
         '';
       };
 
-      forceArticlePurge = mkOption {
-        type = types.int;
+      forceArticlePurge = lib.mkOption {
+        type = lib.types.int;
         default = 0;
         description = ''
           When this option is not 0, users ability to control feed purging
@@ -446,8 +444,8 @@ let
         '';
       };
 
-      enableGZipOutput = mkOption {
-        type = types.bool;
+      enableGZipOutput = lib.mkOption {
+        type = lib.types.bool;
         default = true;
         description = ''
           Selectively gzip output to improve wire performance. This requires
@@ -467,8 +465,8 @@ let
         '';
       };
 
-      plugins = mkOption {
-        type = types.listOf types.str;
+      plugins = lib.mkOption {
+        type = lib.types.listOf lib.types.str;
         default = ["auth_internal" "note"];
         description = ''
           List of plugins to load automatically for all users.
@@ -481,8 +479,8 @@ let
         '';
       };
 
-      pluginPackages = mkOption {
-        type = types.listOf types.package;
+      pluginPackages = lib.mkOption {
+        type = lib.types.listOf lib.types.package;
         default = [];
         description = ''
           List of plugins to install. The list elements are expected to
@@ -491,8 +489,8 @@ let
         '';
       };
 
-      themePackages = mkOption {
-        type = types.listOf types.package;
+      themePackages = lib.mkOption {
+        type = lib.types.listOf lib.types.package;
         default = [];
         description = ''
           List of themes to install. The list elements are expected to
@@ -501,8 +499,8 @@ let
         '';
       };
 
-      logDestination = mkOption {
-        type = types.enum ["" "sql" "syslog"];
+      logDestination = lib.mkOption {
+        type = lib.types.enum ["" "sql" "syslog"];
         default = "sql";
         description = ''
           Log destination to use. Possible values: sql (uses internal logging
@@ -513,8 +511,8 @@ let
       };
 
       updateDaemon = {
-        commandFlags = mkOption {
-          type = types.str;
+        commandFlags = lib.mkOption {
+          type = lib.types.str;
           default = "--quiet";
           description = ''
             Command-line flags passed to the update daemon.
@@ -523,8 +521,8 @@ let
         };
       };
 
-      extraConfig = mkOption {
-        type = types.lines;
+      extraConfig = lib.mkOption {
+        type = lib.types.lines;
         default = "";
         description = ''
           Additional lines to append to `config.php`.
@@ -534,7 +532,7 @@ let
   };
 
   imports = [
-    (mkRemovedOptionModule ["services" "tt-rss" "checkForUpdates"] ''
+    (lib.mkRemovedOptionModule ["services" "tt-rss" "checkForUpdates"] ''
       This option was removed because setting this to true will cause TT-RSS
       to be unable to start if an automatic update of the code in
       services.tt-rss.root leads to a database schema upgrade that is not
@@ -544,7 +542,7 @@ let
 
   ###### implementation
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
 
     assertions = [
       {
@@ -562,11 +560,11 @@ let
       }
     ];
 
-    services.phpfpm.pools = mkIf (cfg.pool == "${poolName}") {
+    services.phpfpm.pools = lib.mkIf (cfg.pool == "${poolName}") {
       ${poolName} = {
         inherit (cfg) user;
         inherit phpPackage;
-        settings = mapAttrs (name: mkDefault) {
+        settings = lib.mapAttrs (name: lib.mkDefault) {
           "listen.owner" = "nginx";
           "listen.group" = "nginx";
           "listen.mode" = "0600";
@@ -582,7 +580,7 @@ let
     };
 
     # NOTE: No configuration is done if not using virtual host
-    services.nginx = mkIf (cfg.virtualHost != null) {
+    services.nginx = lib.mkIf (cfg.virtualHost != null) {
       enable = true;
       virtualHosts = {
         ${cfg.virtualHost} = {
@@ -619,7 +617,7 @@ let
     ];
 
     systemd.services = {
-      phpfpm-tt-rss = mkIf (cfg.pool == "${poolName}") {
+      phpfpm-tt-rss = lib.mkIf (cfg.pool == "${poolName}") {
         restartTriggers = [ servedRoot ];
       };
 
@@ -640,14 +638,14 @@ let
         };
 
         wantedBy = [ "multi-user.target" ];
-        requires = optional mysqlLocal "mysql.service" ++ optional pgsqlLocal "postgresql.service";
-        after = [ "network.target" ] ++ optional mysqlLocal "mysql.service" ++ optional pgsqlLocal "postgresql.service";
+        requires = lib.optional mysqlLocal "mysql.service" ++ lib.optional pgsqlLocal "postgresql.service";
+        after = [ "network.target" ] ++ lib.optional mysqlLocal "mysql.service" ++ lib.optional pgsqlLocal "postgresql.service";
       };
     };
 
-    services.mysql = mkIf mysqlLocal {
+    services.mysql = lib.mkIf mysqlLocal {
       enable = true;
-      package = mkDefault pkgs.mariadb;
+      package = lib.mkDefault pkgs.mariadb;
       ensureDatabases = [ cfg.database.name ];
       ensureUsers = [
         {
@@ -659,8 +657,8 @@ let
       ];
     };
 
-    services.postgresql = mkIf pgsqlLocal {
-      enable = mkDefault true;
+    services.postgresql = lib.mkIf pgsqlLocal {
+      enable = lib.mkDefault true;
       ensureDatabases = [ cfg.database.name ];
       ensureUsers = [
         { name = cfg.database.user;
@@ -669,7 +667,7 @@ let
       ];
     };
 
-    users.users.tt_rss = optionalAttrs (cfg.user == "tt_rss") {
+    users.users.tt_rss = lib.optionalAttrs (cfg.user == "tt_rss") {
       description = "tt-rss service user";
       isSystemUser = true;
       group = "tt_rss";
