From: "nwright" <nathanwrightbusiness@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nextcloud - fix empty files on chunked upload
Date: Wed, 15 May 2024 21:11:15 +0000
Message-ID: <312041.patch.834884aa1288@nixpkgs.nixlore.dev>
In-Reply-To: <312041@nixpkgs.nixlore.dev>
References: <312041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312041/commits/834884aa12883d7714fd79e885cc7582f341feb3
X-GitHub-Login: NateWright
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/nextcloud.nix | 472 +++++++++++-------
 1 file changed, 292 insertions(+), 180 deletions(-)

diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
index 91d03dc16077..31996346ff0d 100644
--- a/nixos/modules/services/web-apps/nextcloud.nix
+++ b/nixos/modules/services/web-apps/nextcloud.nix
@@ -6,7 +6,7 @@ let
   cfg = config.services.nextcloud;
   fpm = config.services.phpfpm.pools.nextcloud;
 
-  jsonFormat = pkgs.formats.json {};
+  jsonFormat = pkgs.formats.json { };
 
   defaultPHPSettings = {
     output_buffering = "0";
@@ -44,14 +44,12 @@ let
     };
   };
 
-  webroot = pkgs.runCommandLocal
-    "${cfg.package.name or "nextcloud"}-with-apps"
-    { }
-    ''
+  webroot =
+    pkgs.runCommandLocal "${cfg.package.name or "nextcloud"}-with-apps" { } ''
       mkdir $out
       ln -sfv "${cfg.package}"/* "$out"
-      ${concatStrings
-        (mapAttrsToList (name: store: optionalString (store.enabled && store?linkTarget) ''
+      ${concatStrings (mapAttrsToList (name: store:
+        optionalString (store.enabled && store ? linkTarget) ''
           if [ -e "$out"/${name} ]; then
             echo "Didn't expect ${name} already in $out!"
             exit 1
@@ -64,20 +62,18 @@ let
 
   phpPackage = cfg.phpPackage.buildEnv {
     extensions = { enabled, all }:
-      (with all; enabled
-        ++ [ bz2 intl sodium ] # recommended
+      (with all;
+        enabled ++ [ bz2 intl sodium ] # recommended
         ++ optional cfg.enableImagemagick imagick
         # Optionally enabled depending on caching settings
-        ++ optional cfg.caching.apcu apcu
-        ++ optional cfg.caching.redis redis
-        ++ optional cfg.caching.memcached memcached
-      )
+        ++ optional cfg.caching.apcu apcu ++ optional cfg.caching.redis redis
+        ++ optional cfg.caching.memcached memcached)
       ++ cfg.phpExtraExtensions all; # Enabled by user
     extraConfig = toKeyValue cfg.phpOptions;
   };
 
   toKeyValue = generators.toKeyValue {
-    mkKeyValue = generators.mkKeyValueDefault {} " = ";
+    mkKeyValue = generators.mkKeyValueDefault { } " = ";
   };
 
   occ = pkgs.writeScriptBin "nextcloud-occ" ''
@@ -107,8 +103,10 @@ let
 
   overrideConfig = let
     c = cfg.config;
-    requiresReadSecretFunction = c.dbpassFile != null || c.objectstore.s3.enable;
-    objectstoreConfig = let s3 = c.objectstore.s3; in optionalString s3.enable ''
+    requiresReadSecretFunction = c.dbpassFile != null
+      || c.objectstore.s3.enable;
+    objectstoreConfig = let s3 = c.objectstore.s3;
+    in optionalString s3.enable ''
       'objectstore' => [
         'class' => '\\OC\\Files\\ObjectStore\\S3',
         'arguments' => [
@@ -116,25 +114,31 @@ let
           'autocreate' => ${boolToString s3.autocreate},
           'key' => '${s3.key}',
           'secret' => nix_read_secret('${s3.secretFile}'),
-          ${optionalString (s3.hostname != null) "'hostname' => '${s3.hostname}',"}
+          ${
+            optionalString (s3.hostname != null)
+            "'hostname' => '${s3.hostname}',"
+          }
           ${optionalString (s3.port != null) "'port' => ${toString s3.port},"}
           'use_ssl' => ${boolToString s3.useSsl},
           ${optionalString (s3.region != null) "'region' => '${s3.region}',"}
           'use_path_style' => ${boolToString s3.usePathStyle},
-          ${optionalString (s3.sseCKeyFile != null) "'sse_c_key' => nix_read_secret('${s3.sseCKeyFile}'),"}
+          ${
+            optionalString (s3.sseCKeyFile != null)
+            "'sse_c_key' => nix_read_secret('${s3.sseCKeyFile}'),"
+          }
         ],
       ]
     '';
-    showAppStoreSetting = cfg.appstoreEnable != null || cfg.extraApps != {};
-    renderedAppStoreSetting =
-      let
-        x = cfg.appstoreEnable;
-      in
-        if x == null then "false"
-        else boolToString x;
-    mkAppStoreConfig = name: { enabled, writable, ... }: optionalString enabled ''
-      [ 'path' => '${webroot}/${name}', 'url' => '/${name}', 'writable' => ${boolToString writable} ],
-    '';
+    showAppStoreSetting = cfg.appstoreEnable != null || cfg.extraApps != { };
+    renderedAppStoreSetting = let x = cfg.appstoreEnable;
+    in if x == null then "false" else boolToString x;
+    mkAppStoreConfig = name:
+      { enabled, writable, ... }:
+      optionalString enabled ''
+        [ 'path' => '${webroot}/${name}', 'url' => '/${name}', 'writable' => ${
+          boolToString writable
+        } ],
+      '';
   in pkgs.writeText "nextcloud-config.php" ''
     <?php
     ${optionalString requiresReadSecretFunction ''
@@ -165,13 +169,23 @@ let
       'apps_paths' => [
         ${concatStrings (mapAttrsToList mkAppStoreConfig appStores)}
       ],
-      ${optionalString (showAppStoreSetting) "'appstoreenabled' => ${renderedAppStoreSetting},"}
-      ${optionalString cfg.caching.apcu "'memcache.local' => '\\OC\\Memcache\\APCu',"}
+      ${
+        optionalString (showAppStoreSetting)
+        "'appstoreenabled' => ${renderedAppStoreSetting},"
+      }
+      ${
+        optionalString cfg.caching.apcu
+        "'memcache.local' => '\\OC\\Memcache\\APCu',"
+      }
       ${optionalString (c.dbname != null) "'dbname' => '${c.dbname}',"}
       ${optionalString (c.dbhost != null) "'dbhost' => '${c.dbhost}',"}
       ${optionalString (c.dbuser != null) "'dbuser' => '${c.dbuser}',"}
-      ${optionalString (c.dbtableprefix != null) "'dbtableprefix' => '${toString c.dbtableprefix}',"}
-      ${optionalString (c.dbpassFile != null) ''
+      ${
+        optionalString (c.dbtableprefix != null)
+        "'dbtableprefix' => '${toString c.dbtableprefix}',"
+      }
+      ${
+        optionalString (c.dbpassFile != null) ''
           'dbpassword' => nix_read_secret(
             "${c.dbpassFile}"
           ),
@@ -196,30 +210,70 @@ let
 in {
 
   imports = [
-    (mkRemovedOptionModule [ "services" "nextcloud" "enableBrokenCiphersForSSE" ] ''
+    (mkRemovedOptionModule [
+      "services"
+      "nextcloud"
+      "enableBrokenCiphersForSSE"
+    ] ''
       This option has no effect since there's no supported Nextcloud version packaged here
       using OpenSSL for RC4 SSE.
     '')
     (mkRemovedOptionModule [ "services" "nextcloud" "config" "dbport" ] ''
       Add port to services.nextcloud.config.dbhost instead.
     '')
-    (mkRenamedOptionModule
-      [ "services" "nextcloud" "logLevel" ] [ "services" "nextcloud" "settings" "loglevel" ])
-    (mkRenamedOptionModule
-      [ "services" "nextcloud" "logType" ] [ "services" "nextcloud" "settings" "log_type" ])
-    (mkRenamedOptionModule
-      [ "services" "nextcloud" "config" "defaultPhoneRegion" ] [ "services" "nextcloud" "settings" "default_phone_region" ])
-    (mkRenamedOptionModule
-      [ "services" "nextcloud" "config" "overwriteProtocol" ] [ "services" "nextcloud" "settings" "overwriteprotocol" ])
-    (mkRenamedOptionModule
-      [ "services" "nextcloud" "skeletonDirectory" ] [ "services" "nextcloud" "settings" "skeletondirectory" ])
-    (mkRenamedOptionModule
-      [ "services" "nextcloud" "globalProfiles" ] [ "services" "nextcloud" "settings" "profile.enabled" ])
-    (mkRenamedOptionModule
-      [ "services" "nextcloud" "config" "extraTrustedDomains" ] [ "services" "nextcloud" "settings" "trusted_domains" ])
-    (mkRenamedOptionModule
-      [ "services" "nextcloud" "config" "trustedProxies" ] [ "services" "nextcloud" "settings" "trusted_proxies" ])
-    (mkRenamedOptionModule ["services" "nextcloud" "extraOptions" ] [ "services" "nextcloud" "settings" ])
+    (mkRenamedOptionModule [ "services" "nextcloud" "logLevel" ] [
+      "services"
+      "nextcloud"
+      "settings"
+      "loglevel"
+    ])
+    (mkRenamedOptionModule [ "services" "nextcloud" "logType" ] [
+      "services"
+      "nextcloud"
+      "settings"
+      "log_type"
+    ])
+    (mkRenamedOptionModule [
+      "services"
+      "nextcloud"
+      "config"
+      "defaultPhoneRegion"
+    ] [ "services" "nextcloud" "settings" "default_phone_region" ])
+    (mkRenamedOptionModule [
+      "services"
+      "nextcloud"
+      "config"
+      "overwriteProtocol"
+    ] [ "services" "nextcloud" "settings" "overwriteprotocol" ])
+    (mkRenamedOptionModule [ "services" "nextcloud" "skeletonDirectory" ] [
+      "services"
+      "nextcloud"
+      "settings"
+      "skeletondirectory"
+    ])
+    (mkRenamedOptionModule [ "services" "nextcloud" "globalProfiles" ] [
+      "services"
+      "nextcloud"
+      "settings"
+      "profile.enabled"
+    ])
+    (mkRenamedOptionModule [
+      "services"
+      "nextcloud"
+      "config"
+      "extraTrustedDomains"
+    ] [ "services" "nextcloud" "settings" "trusted_domains" ])
+    (mkRenamedOptionModule [
+      "services"
+      "nextcloud"
+      "config"
+      "trustedProxies"
+    ] [ "services" "nextcloud" "settings" "trusted_proxies" ])
+    (mkRenamedOptionModule [ "services" "nextcloud" "extraOptions" ] [
+      "services"
+      "nextcloud"
+      "settings"
+    ])
   ];
 
   options.services.nextcloud = {
@@ -262,7 +316,7 @@ in {
             version = "0.6.9";
           };
         }
-        '';
+      '';
     };
     extraAppsEnable = mkOption {
       type = types.bool;
@@ -293,9 +347,7 @@ in {
       description = "Which package to use for the Nextcloud instance.";
       relatedPackages = [ "nextcloud26" "nextcloud27" "nextcloud28" ];
     };
-    phpPackage = mkPackageOption pkgs "php" {
-      example = "php82";
-    };
+    phpPackage = mkPackageOption pkgs "php" { example = "php82"; };
 
     maxUploadSize = mkOption {
       default = "512M";
@@ -317,7 +369,7 @@ in {
 
     phpExtraExtensions = mkOption {
       type = with types; functionTo (listOf package);
-      default = all: [];
+      default = all: [ ];
       defaultText = literalExpression "all: []";
       description = ''
         Additional PHP extensions to use for Nextcloud.
@@ -332,7 +384,8 @@ in {
 
     phpOptions = mkOption {
       type = with types; attrsOf (oneOf [ str int ]);
-      defaultText = literalExpression (generators.toPretty { } defaultPHPSettings);
+      defaultText =
+        literalExpression (generators.toPretty { } defaultPHPSettings);
       description = ''
         Options for PHP's php.ini file for nextcloud.
 
@@ -402,7 +455,6 @@ in {
           Whether to create the database and database user locally.
         '';
       };
-
     };
 
     config = {
@@ -430,10 +482,12 @@ in {
       };
       dbhost = mkOption {
         type = types.nullOr types.str;
-        default =
-          if pgsqlLocal then "/run/postgresql"
-          else if mysqlLocal then "localhost:/run/mysqld/mysqld.sock"
-          else "localhost";
+        default = if pgsqlLocal then
+          "/run/postgresql"
+        else if mysqlLocal then
+          "localhost:/run/mysqld/mysqld.sock"
+        else
+          "localhost";
         defaultText = "localhost";
         example = "localhost:5000";
         description = ''
@@ -572,11 +626,11 @@ in {
     };
 
     enableImagemagick = mkEnableOption ''
-        the ImageMagick module for PHP.
-        This is used by the theming app and for generating previews of certain images (e.g. SVG and HEIF).
-        You may want to disable it for increased security. In that case, previews will still be available
-        for some images (e.g. JPEG and PNG).
-        See <https://github.com/nextcloud/server/issues/13099>.
+      the ImageMagick module for PHP.
+      This is used by the theming app and for generating previews of certain images (e.g. SVG and HEIF).
+      You may want to disable it for increased security. In that case, previews will still be available
+      for some images (e.g. JPEG and PNG).
+      See <https://github.com/nextcloud/server/issues/13099>.
     '' // {
       default = true;
     };
@@ -584,7 +638,8 @@ in {
     configureRedis = lib.mkOption {
       type = lib.types.bool;
       default = config.services.nextcloud.notify_push.enable;
-      defaultText = literalExpression "config.services.nextcloud.notify_push.enable";
+      defaultText =
+        literalExpression "config.services.nextcloud.notify_push.enable";
       description = ''
         Whether to configure Nextcloud to use the recommended Redis settings for small instances.
 
@@ -690,7 +745,7 @@ in {
           };
           trusted_domains = mkOption {
             type = types.listOf types.str;
-            default = [];
+            default = [ ];
             description = ''
               Trusted domains, from which the nextcloud installation will be
               accessible. You don't need to add
@@ -699,7 +754,7 @@ in {
           };
           trusted_proxies = mkOption {
             type = types.listOf types.str;
-            default = [];
+            default = [ ];
             description = ''
               Trusted proxies, to provide if the nextcloud installation is being
               proxied to secure against e.g. spoofing.
@@ -750,19 +805,20 @@ in {
           };
         };
       };
-      default = {};
+      default = { };
       description = ''
         Extra options which should be appended to Nextcloud's config.php file.
       '';
-      example = literalExpression '' {
-        redis = {
-          host = "/run/redis/redis.sock";
-          port = 0;
-          dbindex = 0;
-          password = "secret";
-          timeout = 1.5;
-        };
-      } '';
+      example = literalExpression ''
+        {
+               redis = {
+                 host = "/run/redis/redis.sock";
+                 port = 0;
+                 dbindex = 0;
+                 password = "secret";
+                 timeout = 1.5;
+               };
+             } '';
     };
 
     secretFile = mkOption {
@@ -802,43 +858,54 @@ in {
           ''
             A legacy Nextcloud install (from before NixOS ${nixos}) may be installed.
 
-            After nextcloud${toString major} is installed successfully, you can safely upgrade
-            to ${toString (major + 1)}. The latest version available is Nextcloud${toString latest}.
-
-            Please note that Nextcloud doesn't support upgrades across multiple major versions
-            (i.e. an upgrade from 16 is possible to 17, but not 16 to 18).
+          After nextcloud${
+            toString major
+          } is installed successfully, you can safely upgrade
+          to ${
+            toString (major + 1)
+          }. The latest version available is Nextcloud${toString latest}.
 
-            The package can be upgraded by explicitly declaring the service-option
-            `services.nextcloud.package`.
-          '';
+          Please note that Nextcloud doesn't support upgrades across multiple major versions
+          (i.e. an upgrade from 16 is possible to 17, but not 16 to 18).
 
+          The package can be upgraded by explicitly declaring the service-option
+          `services.nextcloud.package`.
+        '';
       in (optional (cfg.poolConfig != null) ''
-          Using config.services.nextcloud.poolConfig is deprecated and will become unsupported in a future release.
-          Please migrate your configuration to config.services.nextcloud.poolSettings.
-        '')
-        ++ (optional (versionOlder cfg.package.version "25") (upgradeWarning 24 "22.11"))
-        ++ (optional (versionOlder cfg.package.version "26") (upgradeWarning 25 "23.05"))
-        ++ (optional (versionOlder cfg.package.version "27") (upgradeWarning 26 "23.11"))
-        ++ (optional (versionOlder cfg.package.version "28") (upgradeWarning 27 "24.05"))
-        ++ (optional (versionOlder cfg.package.version "29") (upgradeWarning 28 "24.11"));
+        Using config.services.nextcloud.poolConfig is deprecated and will become unsupported in a future release.
+        Please migrate your configuration to config.services.nextcloud.poolSettings.
+      '') ++ (optional (versionOlder cfg.package.version "25")
+        (upgradeWarning 24 "22.11"))
+      ++ (optional (versionOlder cfg.package.version "26")
+        (upgradeWarning 25 "23.05"))
+      ++ (optional (versionOlder cfg.package.version "27")
+        (upgradeWarning 26 "23.11"))
+      ++ (optional (versionOlder cfg.package.version "28")
+        (upgradeWarning 27 "24.05"))
+      ++ (optional (versionOlder cfg.package.version "29")
+        (upgradeWarning 28 "24.11"));
 
       services.nextcloud.package = with pkgs;
-        mkDefault (
-          if pkgs ? nextcloud
-            then throw ''
-              The `pkgs.nextcloud`-attribute has been removed. If it's supposed to be the default
-              nextcloud defined in an overlay, please set `services.nextcloud.package` to
-              `pkgs.nextcloud`.
-            ''
-          else if versionOlder stateVersion "23.05" then nextcloud25
-          else if versionOlder stateVersion "23.11" then nextcloud26
-          else if versionOlder stateVersion "24.05" then nextcloud27
-          else nextcloud29
-        );
+        mkDefault (if pkgs ? nextcloud then
+          throw ''
+            The `pkgs.nextcloud`-attribute has been removed. If it's supposed to be the default
+            nextcloud defined in an overlay, please set `services.nextcloud.package` to
+            `pkgs.nextcloud`.
+          ''
+        else if versionOlder stateVersion "23.05" then
+          nextcloud25
+        else if versionOlder stateVersion "23.11" then
+          nextcloud26
+        else if versionOlder stateVersion "24.05" then
+          nextcloud27
+        else
+          nextcloud29);
 
       services.nextcloud.phpPackage =
-        if versionOlder cfg.package.version "29" then pkgs.php82
-        else pkgs.php83;
+        if versionOlder cfg.package.version "29" then
+          pkgs.php82
+        else
+          pkgs.php83;
 
       services.nextcloud.phpOptions = mkMerge [
         (mapAttrs (const mkOptionDefault) defaultPHPSettings)
@@ -847,14 +914,13 @@ in {
           post_max_size = cfg.maxUploadSize;
           memory_limit = cfg.maxUploadSize;
         }
-        (mkIf cfg.caching.apcu {
-          "apc.enable_cli" = "1";
-        })
+        (mkIf cfg.caching.apcu { "apc.enable_cli" = "1"; })
       ];
     }
 
-    { assertions = [
-      { assertion = cfg.database.createLocally -> cfg.config.dbpassFile == null;
+    {
+      assertions = [{
+        assertion = cfg.database.createLocally -> cfg.config.dbpassFile == null;
         message = ''
           Using `services.nextcloud.database.createLocally` with database
           password authentication is no longer supported.
@@ -869,10 +935,11 @@ in {
           `services.nextcloud.config.dbhost` to use socket authentication
           instead of password.
         '';
-      }
-    ]; }
+      }];
+    }
 
-    { systemd.timers.nextcloud-cron = {
+    {
+      systemd.timers.nextcloud-cron = {
         wantedBy = [ "timers.target" ];
         after = [ "nextcloud-setup.service" ];
         timerConfig = {
@@ -882,14 +949,15 @@ in {
         };
       };
 
-      systemd.tmpfiles.rules = map (dir: "d ${dir} 0750 nextcloud nextcloud - -") [
-        "${cfg.home}"
-        "${datadir}/config"
-        "${datadir}/data"
-        "${cfg.home}/store-apps"
-      ] ++ [
-        "L+ ${datadir}/config/override.config.php - - - - ${overrideConfig}"
-      ];
+      systemd.tmpfiles.rules =
+        map (dir: "d ${dir} 0750 nextcloud nextcloud - -") [
+          "${cfg.home}"
+          "${datadir}/config"
+          "${datadir}/data"
+          "${cfg.home}/store-apps"
+        ] ++ [
+          "L+ ${datadir}/config/override.config.php - - - - ${overrideConfig}"
+        ];
 
       systemd.services = {
         # When upgrading the Nextcloud package, Nextcloud can report errors such as
@@ -903,9 +971,10 @@ in {
             mkExport = { arg, value }: "export ${arg}=${value}";
             dbpass = {
               arg = "DBPASS";
-              value = if c.dbpassFile != null
-                then ''"$(<"${toString c.dbpassFile}")"''
-                else ''""'';
+              value = if c.dbpassFile != null then
+                ''"$(<"${toString c.dbpassFile}")"''
+              else
+                ''""'';
             };
             adminpass = {
               arg = "ADMINPASS";
@@ -913,36 +982,39 @@ in {
             };
             installFlags = concatStringsSep " \\\n    "
               (mapAttrsToList (k: v: "${k} ${toString v}") {
-              "--database" = ''"${c.dbtype}"'';
-              # The following attributes are optional depending on the type of
-              # database.  Those that evaluate to null on the left hand side
-              # will be omitted.
-              ${if c.dbname != null then "--database-name" else null} = ''"${c.dbname}"'';
-              ${if c.dbhost != null then "--database-host" else null} = ''"${c.dbhost}"'';
-              ${if c.dbuser != null then "--database-user" else null} = ''"${c.dbuser}"'';
-              "--database-pass" = "\"\$${dbpass.arg}\"";
-              "--admin-user" = ''"${c.adminuser}"'';
-              "--admin-pass" = "\"\$${adminpass.arg}\"";
-              "--data-dir" = ''"${datadir}/data"'';
-            });
+                "--database" = ''"${c.dbtype}"'';
+                # The following attributes are optional depending on the type of
+                # database.  Those that evaluate to null on the left hand side
+                # will be omitted.
+                ${if c.dbname != null then "--database-name" else null} =
+                  ''"${c.dbname}"'';
+                ${if c.dbhost != null then "--database-host" else null} =
+                  ''"${c.dbhost}"'';
+                ${if c.dbuser != null then "--database-user" else null} =
+                  ''"${c.dbuser}"'';
+                "--database-pass" = ''"''$${dbpass.arg}"'';
+                "--admin-user" = ''"${c.adminuser}"'';
+                "--admin-pass" = ''"''$${adminpass.arg}"'';
+                "--data-dir" = ''"${datadir}/data"'';
+              });
           in ''
             ${mkExport dbpass}
             ${mkExport adminpass}
             ${occ}/bin/nextcloud-occ maintenance:install \
                 ${installFlags}
           '';
-          occSetTrustedDomainsCmd = concatStringsSep "\n" (imap0
-            (i: v: ''
-              ${occ}/bin/nextcloud-occ config:system:set trusted_domains \
-                ${toString i} --value="${toString v}"
-            '') ([ cfg.hostName ] ++ cfg.settings.trusted_domains));
-
+          occSetTrustedDomainsCmd = concatStringsSep "\n" (imap0 (i: v: ''
+            ${occ}/bin/nextcloud-occ config:system:set trusted_domains \
+              ${toString i} --value="${toString v}"
+          '') ([ cfg.hostName ] ++ cfg.settings.trusted_domains));
         in {
           wantedBy = [ "multi-user.target" ];
           wants = [ "nextcloud-update-db.service" ];
           before = [ "phpfpm-nextcloud.service" ];
-          after = optional mysqlLocal "mysql.service" ++ optional pgsqlLocal "postgresql.service";
-          requires = optional mysqlLocal "mysql.service" ++ optional pgsqlLocal "postgresql.service";
+          after = optional mysqlLocal "mysql.service"
+            ++ optional pgsqlLocal "postgresql.service";
+          requires = optional mysqlLocal "mysql.service"
+            ++ optional pgsqlLocal "postgresql.service";
           path = [ occ ];
           restartTriggers = [ overrideConfig ];
           script = ''
@@ -982,8 +1054,10 @@ in {
             ${occ}/bin/nextcloud-occ config:system:delete trusted_domains
 
             ${optionalString (cfg.extraAppsEnable && cfg.extraApps != { }) ''
-                # Try to enable apps
-                ${occ}/bin/nextcloud-occ app:enable ${concatStringsSep " " (attrNames cfg.extraApps)}
+              # Try to enable apps
+              ${occ}/bin/nextcloud-occ app:enable ${
+                concatStringsSep " " (attrNames cfg.extraApps)
+              }
             ''}
 
             ${occSetTrustedDomainsCmd}
@@ -992,7 +1066,8 @@ in {
           serviceConfig.User = "nextcloud";
           # On Nextcloud ≥ 26, it is not necessary to patch the database files to prevent
           # an automatic creation of the database user.
-          environment.NC_setup_create_db_user = lib.mkIf (nextcloudGreaterOrEqualThan "26") "false";
+          environment.NC_setup_create_db_user =
+            lib.mkIf (nextcloudGreaterOrEqualThan "26") "false";
         };
         nextcloud-cron = {
           after = [ "nextcloud-setup.service" ];
@@ -1000,7 +1075,8 @@ in {
           serviceConfig = {
             Type = "exec";
             User = "nextcloud";
-            ExecCondition = "${lib.getExe phpPackage} -f ${webroot}/occ status -e";
+            ExecCondition =
+              "${lib.getExe phpPackage} -f ${webroot}/occ status -e";
             ExecStart = "${lib.getExe phpPackage} -f ${webroot}/cron.php";
             KillMode = "process";
           };
@@ -1025,7 +1101,8 @@ in {
           serviceConfig = {
             Type = "exec";
             User = "nextcloud";
-            ExecCondition = "${lib.getExe phpPackage} -f ${webroot}/occ status -e";
+            ExecCondition =
+              "${lib.getExe phpPackage} -f ${webroot}/occ status -e";
           };
         };
       };
@@ -1037,7 +1114,8 @@ in {
           phpPackage = phpPackage;
           phpEnv = {
             NEXTCLOUD_CONFIG_DIR = "${datadir}/config";
-            PATH = "/run/wrappers/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin:/usr/bin:/bin";
+            PATH =
+              "/run/wrappers/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin:/usr/bin:/bin";
           };
           settings = mapAttrs (name: mkDefault) {
             "listen.owner" = config.services.nginx.user;
@@ -1052,7 +1130,8 @@ in {
         group = "nextcloud";
         isSystemUser = true;
       };
-      users.groups.nextcloud.members = [ "nextcloud" config.services.nginx.user ];
+      users.groups.nextcloud.members =
+        [ "nextcloud" config.services.nginx.user ];
 
       environment.systemPackages = [ occ ];
 
@@ -1082,17 +1161,20 @@ in {
 
       services.nextcloud = {
         caching.redis = lib.mkIf cfg.configureRedis true;
-        settings = mkMerge [({
-          datadirectory = lib.mkDefault "${datadir}/data";
-          trusted_domains = [ cfg.hostName ];
-        }) (lib.mkIf cfg.configureRedis {
-          "memcache.distributed" = ''\OC\Memcache\Redis'';
-          "memcache.locking" = ''\OC\Memcache\Redis'';
-          redis = {
-            host = config.services.redis.servers.nextcloud.unixSocket;
-            port = 0;
-          };
-        })];
+        settings = mkMerge [
+          ({
+            datadirectory = lib.mkDefault "${datadir}/data";
+            trusted_domains = [ cfg.hostName ];
+          })
+          (lib.mkIf cfg.configureRedis {
+            "memcache.distributed" = "\\OC\\Memcache\\Redis";
+            "memcache.locking" = "\\OC\\Memcache\\Redis";
+            redis = {
+              host = config.services.redis.servers.nextcloud.unixSocket;
+              port = 0;
+            };
+          })
+        ];
       };
 
       services.nginx.enable = mkDefault true;
@@ -1143,11 +1225,36 @@ in {
               return 404;
             '';
           };
+          "~ remote.php(?:$|/)" = {
+            priority = 500;
+            extraConfig = ''
+              # legacy support (i.e. static files and directories in cfg.package)
+              rewrite ^/(?!index|remote|public|cron|core\/ajax\/update|status|ocs\/v[12]|updater\/.+|oc[s${
+                optionalString (!ocmProviderIsNotAStaticDirAnymore) "m"
+              }]-provider\/.+|.+\/richdocumentscode\/proxy) /index.php$request_uri;
+              include ${config.services.nginx.package}/conf/fastcgi.conf;
+              fastcgi_split_path_info ^(.+?\.php)(\\/.*)$;
+              set $path_info $fastcgi_path_info;
+              try_files $fastcgi_script_name =404;
+              fastcgi_param PATH_INFO $path_info;
+              fastcgi_param SCRIPT_FILENAME $document_root$fastcgi_script_name;
+              fastcgi_param HTTPS ${if cfg.https then "on" else "off"};
+              fastcgi_param modHeadersAvailable true;
+              fastcgi_param front_controller_active true;
+              fastcgi_pass unix:${fpm.socket};
+              fastcgi_intercept_errors on;
+              fastcgi_request_buffering on;
+              chunked_transfer_encoding on;
+              fastcgi_read_timeout ${builtins.toString cfg.fastcgiTimeout}s;
+            '';
+          };
           "~ \\.php(?:$|/)" = {
             priority = 500;
             extraConfig = ''
               # legacy support (i.e. static files and directories in cfg.package)
-              rewrite ^/(?!index|remote|public|cron|core\/ajax\/update|status|ocs\/v[12]|updater\/.+|oc[s${optionalString (!ocmProviderIsNotAStaticDirAnymore) "m"}]-provider\/.+|.+\/richdocumentscode\/proxy) /index.php$request_uri;
+              rewrite ^/(?!index|remote|public|cron|core\/ajax\/update|status|ocs\/v[12]|updater\/.+|oc[s${
+                optionalString (!ocmProviderIsNotAStaticDirAnymore) "m"
+              }]-provider\/.+|.+\/richdocumentscode\/proxy) /index.php$request_uri;
               include ${config.services.nginx.package}/conf/fastcgi.conf;
               fastcgi_split_path_info ^(.+?\.php)(\\/.*)$;
               set $path_info $fastcgi_path_info;
@@ -1163,18 +1270,21 @@ in {
               fastcgi_read_timeout ${builtins.toString cfg.fastcgiTimeout}s;
             '';
           };
-          "~ \\.(?:css|js|mjs|svg|gif|png|jpg|jpeg|ico|wasm|tflite|map|html|ttf|bcmap|mp4|webm|ogg|flac)$".extraConfig = ''
-            try_files $uri /index.php$request_uri;
-            expires 6M;
-            access_log off;
-            location ~ \.mjs$ {
-              default_type text/javascript;
-            }
-            location ~ \.wasm$ {
-              default_type application/wasm;
-            }
-          '';
-          "~ ^\\/(?:updater|ocs-provider${optionalString (!ocmProviderIsNotAStaticDirAnymore) "|ocm-provider"})(?:$|\\/)".extraConfig = ''
+          "~ \\.(?:css|js|mjs|svg|gif|png|jpg|jpeg|ico|wasm|tflite|map|html|ttf|bcmap|mp4|webm|ogg|flac)$".extraConfig =
+            ''
+              try_files $uri /index.php$request_uri;
+              expires 6M;
+              access_log off;
+              location ~ \.mjs$ {
+                default_type text/javascript;
+              }
+              location ~ \.wasm$ {
+                default_type application/wasm;
+              }
+            '';
+          "~ ^\\/(?:updater|ocs-provider${
+            optionalString (!ocmProviderIsNotAStaticDirAnymore) "|ocm-provider"
+          })(?:$|\\/)".extraConfig = ''
             try_files $uri/ =404;
             index index.php;
           '';
@@ -1203,7 +1313,9 @@ in {
             add_header Referrer-Policy no-referrer;
           ''}
           ${optionalString (cfg.https) ''
-            add_header Strict-Transport-Security "max-age=${toString cfg.nginx.hstsMaxAge}; includeSubDomains" always;
+            add_header Strict-Transport-Security "max-age=${
+              toString cfg.nginx.hstsMaxAge
+            }; includeSubDomains" always;
           ''}
           client_max_body_size ${cfg.maxUploadSize};
           fastcgi_buffers 64 4K;
