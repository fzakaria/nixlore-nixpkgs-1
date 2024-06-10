From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] treewide: change phpOptions to attribute set
Date: Mon, 10 Jun 2024 09:24:53 +0000
Message-ID: <318740.patch.86c99622fd7b@nixpkgs.nixlore.dev>
In-Reply-To: <318740@nixpkgs.nixlore.dev>
References: <318740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318740/commits/86c99622fd7bfb6e815e37880718350a10340ab9
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/mail/roundcube.nix     | 12 +--
 nixos/modules/services/misc/zoneminder.nix    |  4 +-
 .../modules/services/monitoring/librenms.nix  |  2 +-
 nixos/modules/services/web-apps/agorakit.nix  | 10 +--
 nixos/modules/services/web-apps/bookstack.nix | 10 +--
 nixos/modules/services/web-apps/davis.nix     |  4 +-
 nixos/modules/services/web-apps/drupal.nix    | 21 ++++--
 .../web-apps/firefly-iii-data-importer.nix    |  6 +-
 .../modules/services/web-apps/firefly-iii.nix |  6 +-
 nixos/modules/services/web-apps/flarum.nix    | 11 ++-
 nixos/modules/services/web-apps/freescout.nix |  8 +-
 .../web-apps/icingaweb2/icingaweb2.nix        |  4 +-
 nixos/modules/services/web-apps/matomo.nix    |  8 +-
 nixos/modules/services/web-apps/monica.nix    | 10 +--
 nixos/modules/services/web-apps/moodle.nix    | 10 +--
 nixos/modules/services/web-apps/movim.nix     |  8 +-
 nixos/modules/services/web-apps/nextcloud.md  |  2 +-
 nixos/modules/services/web-apps/part-db.nix   |  6 +-
 nixos/modules/services/web-apps/pixelfed.nix  |  8 +-
 .../modules/services/web-apps/privatebin.nix  |  6 +-
 nixos/modules/services/web-apps/snipe-it.nix  |  8 +-
 .../services/web-apps/speedtest-tracker.nix   |  6 +-
 nixos/modules/services/web-apps/zabbix.nix    | 32 ++++----
 .../web-servers/apache-httpd/default.nix      | 75 ++++++++++++++-----
 .../services/web-servers/phpfpm/default.nix   | 36 +++++----
 25 files changed, 180 insertions(+), 133 deletions(-)

diff --git a/nixos/modules/services/mail/roundcube.nix b/nixos/modules/services/mail/roundcube.nix
index de1d9a7f1cda..8cd2a1d723d2 100644
--- a/nixos/modules/services/mail/roundcube.nix
+++ b/nixos/modules/services/mail/roundcube.nix
@@ -238,12 +238,12 @@ in
 
     services.phpfpm.pools.roundcube = {
       user = if localDB then user else "nginx";
-      phpOptions = ''
-        error_log = '/dev/stderr'
-        log_errors = on
-        post_max_size = ${cfg.maxAttachmentSize}
-        upload_max_filesize = ${cfg.maxAttachmentSize}
-      '';
+      phpOptions = {
+        error_log = "/dev/stderr";
+        log_errors = "on";
+        post_max_size = cfg.maxAttachmentSize;
+        upload_max_filesize = cfg.maxAttachmentSize;
+      };
       settings = lib.mapAttrs (name: lib.mkDefault) {
         "listen.owner" = config.services.nginx.user;
         "listen.group" = config.services.nginx.group;
diff --git a/nixos/modules/services/misc/zoneminder.nix b/nixos/modules/services/misc/zoneminder.nix
index fc886a859da1..f85b1e1da9c9 100644
--- a/nixos/modules/services/misc/zoneminder.nix
+++ b/nixos/modules/services/misc/zoneminder.nix
@@ -314,9 +314,7 @@ in
               all.sysvsem
             ]
           );
-          phpOptions = ''
-            date.timezone = "${config.time.timeZone}"
-          '';
+          phpOptions."date.timezone" = config.time.timeZone;
           settings = lib.mapAttrs (name: lib.mkDefault) {
             "listen.owner" = user;
             "listen.group" = group;
diff --git a/nixos/modules/services/monitoring/librenms.nix b/nixos/modules/services/monitoring/librenms.nix
index 2bfaccff7377..8c931b3f627c 100644
--- a/nixos/modules/services/monitoring/librenms.nix
+++ b/nixos/modules/services/monitoring/librenms.nix
@@ -566,7 +566,7 @@ in
       user = cfg.user;
       group = cfg.group;
       inherit (package) phpPackage;
-      phpOptions = toKeyValue cfg.phpOptions;
+      phpOptions = cfg.phpOptions;
       settings = {
         "listen.mode" = "0660";
         "listen.owner" = config.services.nginx.user;
diff --git a/nixos/modules/services/web-apps/agorakit.nix b/nixos/modules/services/web-apps/agorakit.nix
index 97a460e4de4c..3a23df45e98a 100644
--- a/nixos/modules/services/web-apps/agorakit.nix
+++ b/nixos/modules/services/web-apps/agorakit.nix
@@ -343,11 +343,11 @@ in
     services.phpfpm.pools.agorakit = {
       inherit user group;
       phpPackage = cfg.phpPackage;
-      phpOptions = ''
-        log_errors = on
-        post_max_size = ${cfg.maxUploadSize}
-        upload_max_filesize = ${cfg.maxUploadSize}
-      '';
+      phpOptions = {
+        log_errors = "on";
+        post_max_size = cfg.maxUploadSize;
+        upload_max_filesize = cfg.maxUploadSize;
+      };
       settings = {
         "listen.mode" = "0660";
         "listen.owner" = user;
diff --git a/nixos/modules/services/web-apps/bookstack.nix b/nixos/modules/services/web-apps/bookstack.nix
index ff913c306640..a2f92c7e65f7 100644
--- a/nixos/modules/services/web-apps/bookstack.nix
+++ b/nixos/modules/services/web-apps/bookstack.nix
@@ -372,11 +372,11 @@ in
     services.phpfpm.pools.bookstack = {
       inherit user group;
       phpPackage = cfg.package.phpPackage;
-      phpOptions = ''
-        log_errors = on
-        post_max_size = ${cfg.maxUploadSize}
-        upload_max_filesize = ${cfg.maxUploadSize}
-      '';
+      phpOptions = {
+        log_errors = "on";
+        post_max_size = cfg.maxUploadSize;
+        upload_max_filesize = cfg.maxUploadSize;
+      };
       settings = {
         "listen.mode" = lib.mkDefault "0660";
         "listen.owner" = lib.mkDefault user;
diff --git a/nixos/modules/services/web-apps/davis.nix b/nixos/modules/services/web-apps/davis.nix
index 515fa761a8c8..498f5383b3eb 100644
--- a/nixos/modules/services/web-apps/davis.nix
+++ b/nixos/modules/services/web-apps/davis.nix
@@ -379,9 +379,7 @@ in
 
       services.phpfpm.pools.davis = {
         inherit user group;
-        phpOptions = ''
-          log_errors = on
-        '';
+        phpOptions.log_errors = "on";
         phpEnv = {
           ENV_DIR = "${cfg.dataDir}";
           APP_CACHE_DIR = "${cfg.dataDir}/var/cache";
diff --git a/nixos/modules/services/web-apps/drupal.nix b/nixos/modules/services/web-apps/drupal.nix
index b071e465145a..7a70543ca4c7 100644
--- a/nixos/modules/services/web-apps/drupal.nix
+++ b/nixos/modules/services/web-apps/drupal.nix
@@ -350,18 +350,27 @@ let
         };
 
         phpOptions = mkOption {
-          type = types.attrsOf types.str;
+          type =
+            with types;
+            attrsOf (
+              nullOr (oneOf [
+                bool
+                int
+                float
+                str
+              ])
+            );
           default = { };
           description = ''
             Options for PHP's php.ini file for this Drupal site.
           '';
           example = literalExpression ''
             {
-              "opcache.interned_strings_buffer" = "8";
-              "opcache.max_accelerated_files" = "10000";
-              "opcache.memory_consumption" = "128";
-              "opcache.revalidate_freq" = "15";
-              "opcache.fast_shutdown" = "1";
+              "opcache.interned_strings_buffer" = 8;
+              "opcache.max_accelerated_files" = 10000;
+              "opcache.memory_consumption" = 128;
+              "opcache.revalidate_freq" = 15;
+              "opcache.fast_shutdown" = 1;
             }
           '';
         };
diff --git a/nixos/modules/services/web-apps/firefly-iii-data-importer.nix b/nixos/modules/services/web-apps/firefly-iii-data-importer.nix
index 5aca08767930..ed2e9933e809 100644
--- a/nixos/modules/services/web-apps/firefly-iii-data-importer.nix
+++ b/nixos/modules/services/web-apps/firefly-iii-data-importer.nix
@@ -201,9 +201,9 @@ in
     services.phpfpm.pools.firefly-iii-data-importer = {
       inherit user group;
       phpPackage = cfg.package.phpPackage;
-      phpOptions = ''
-        log_errors = on
-      '';
+      phpOptions = {
+        log_errors = "on";
+      };
       settings = {
         "listen.mode" = lib.mkDefault "0660";
         "listen.owner" = lib.mkDefault (if cfg.enableNginx then config.services.nginx.user else user);
diff --git a/nixos/modules/services/web-apps/firefly-iii.nix b/nixos/modules/services/web-apps/firefly-iii.nix
index 8348baec6279..2e992c340db4 100644
--- a/nixos/modules/services/web-apps/firefly-iii.nix
+++ b/nixos/modules/services/web-apps/firefly-iii.nix
@@ -294,9 +294,9 @@ in
     services.phpfpm.pools.firefly-iii = {
       inherit user group;
       phpPackage = cfg.package.phpPackage;
-      phpOptions = ''
-        log_errors = on
-      '';
+      phpOptions = {
+        log_errors = "on";
+      };
       settings = {
         "listen.mode" = lib.mkDefault "0660";
         "listen.owner" = lib.mkDefault (if cfg.enableNginx then config.services.nginx.user else user);
diff --git a/nixos/modules/services/web-apps/flarum.nix b/nixos/modules/services/web-apps/flarum.nix
index 0ffa76ffdec2..65316b890740 100644
--- a/nixos/modules/services/web-apps/flarum.nix
+++ b/nixos/modules/services/web-apps/flarum.nix
@@ -310,12 +310,11 @@ in
         "pm.min_spare_servers" = mkDefault 1;
         "pm.max_spare_servers" = mkDefault 3;
       };
-      # mkBefore so the pool's own phpOptions can override these
-      phpOptions = mkBefore ''
-        error_log = syslog
-        log_errors = on
-        memory_limit = ${memoryLimit}
-      '';
+      phpOptions = {
+        error_log = "syslog";
+        log_errors = "on";
+        memory_limit = "${memoryLimit}";
+      };
     };
 
     services.nginx = {
diff --git a/nixos/modules/services/web-apps/freescout.nix b/nixos/modules/services/web-apps/freescout.nix
index 7c1339604c5f..e73f0d51d656 100644
--- a/nixos/modules/services/web-apps/freescout.nix
+++ b/nixos/modules/services/web-apps/freescout.nix
@@ -339,10 +339,10 @@ in
     services.phpfpm.pools.${user} = {
       inherit phpPackage user group;
 
-      phpOptions = ''
-        display_errors = On
-        display_startup_errors = On
-      '';
+      phpOptions = {
+        display_errors = "On";
+        display_startup_errors = "On";
+      };
       settings = {
         "listen.owner" = user;
         "listen.group" = config.services.nginx.group;
diff --git a/nixos/modules/services/web-apps/icingaweb2/icingaweb2.nix b/nixos/modules/services/web-apps/icingaweb2/icingaweb2.nix
index b7d9dd3dbfe1..c0dbb4cc0284 100644
--- a/nixos/modules/services/web-apps/icingaweb2/icingaweb2.nix
+++ b/nixos/modules/services/web-apps/icingaweb2/icingaweb2.nix
@@ -196,9 +196,7 @@ in
           );
         };
         phpPackage = pkgs.php83.withExtensions ({ enabled, all }: [ all.imagick ] ++ enabled);
-        phpOptions = ''
-          date.timezone = "${cfg.timezone}"
-        '';
+        phpOptions."date.timezone" = cfg.timezone;
         settings = mapAttrs (name: mkDefault) {
           "listen.owner" = config.services.nginx.user;
           "listen.group" = config.services.nginx.group;
diff --git a/nixos/modules/services/web-apps/matomo.nix b/nixos/modules/services/web-apps/matomo.nix
index a4981a6ad6f8..0c0264dc1a5c 100644
--- a/nixos/modules/services/web-apps/matomo.nix
+++ b/nixos/modules/services/web-apps/matomo.nix
@@ -272,10 +272,10 @@ in
       {
         ${pool} = {
           inherit user;
-          phpOptions = ''
-            error_log = 'stderr'
-            log_errors = on
-          '';
+          phpOptions = {
+            error_log = "stderr";
+            log_errors = "on";
+          };
           settings = mapAttrs (name: mkDefault) {
             "listen.owner" = socketOwner;
             "listen.group" = "root";
diff --git a/nixos/modules/services/web-apps/monica.nix b/nixos/modules/services/web-apps/monica.nix
index 43bc381176db..7b9a38afd4ee 100644
--- a/nixos/modules/services/web-apps/monica.nix
+++ b/nixos/modules/services/web-apps/monica.nix
@@ -345,11 +345,11 @@ in
     services.phpfpm.pools.monica = {
       inherit user group;
       phpPackage = cfg.phpPackage;
-      phpOptions = ''
-        log_errors = on
-        post_max_size = ${cfg.maxUploadSize}
-        upload_max_filesize = ${cfg.maxUploadSize}
-      '';
+      phpOptions = {
+        log_errors = "on";
+        post_max_size = cfg.maxUploadSize;
+        upload_max_filesize = cfg.maxUploadSize;
+      };
       settings = {
         "listen.mode" = "0660";
         "listen.owner" = user;
diff --git a/nixos/modules/services/web-apps/moodle.nix b/nixos/modules/services/web-apps/moodle.nix
index 4967587aa5b4..9eaffe3ef9b5 100644
--- a/nixos/modules/services/web-apps/moodle.nix
+++ b/nixos/modules/services/web-apps/moodle.nix
@@ -307,11 +307,11 @@ in
       inherit user group;
       phpPackage = phpExt;
       phpEnv.MOODLE_CONFIG = "${moodleConfig}";
-      phpOptions = ''
-        zend_extension = opcache.so
-        opcache.enable = 1
-        max_input_vars = 5000
-      '';
+      phpOptions = {
+        zend_extension = "opcache.so";
+        "opcache.enable" = 1;
+        max_input_vars = 5000;
+      };
       settings = {
         "listen.owner" = config.services.httpd.user;
         "listen.group" = config.services.httpd.group;
diff --git a/nixos/modules/services/web-apps/movim.nix b/nixos/modules/services/web-apps/movim.nix
index ad2f1977ad81..f7dc06377c05 100644
--- a/nixos/modules/services/web-apps/movim.nix
+++ b/nixos/modules/services/web-apps/movim.nix
@@ -821,10 +821,10 @@ in
         user = cfg.user;
         group = cfg.group;
 
-        phpOptions = ''
-          error_log = 'stderr'
-          log_errors = on
-        '';
+        phpOptions = {
+          error_log = "stderr";
+          log_errors = "on";
+        };
 
         settings = {
           "listen.owner" = socketOwner;
diff --git a/nixos/modules/services/web-apps/nextcloud.md b/nixos/modules/services/web-apps/nextcloud.md
index c4fb11759d26..e21be7a03b77 100644
--- a/nixos/modules/services/web-apps/nextcloud.md
+++ b/nixos/modules/services/web-apps/nextcloud.md
@@ -218,7 +218,7 @@ release notes when upgrading.
     the cache size to zero:
 
     ```nix
-    { services.nextcloud.phpOptions."realpath_cache_size" = "0"; }
+    { services.nextcloud.phpOptions.realpath_cache_size = 0; }
     ```
 
   - **Empty Files on chunked uploads**
diff --git a/nixos/modules/services/web-apps/part-db.nix b/nixos/modules/services/web-apps/part-db.nix
index ef5f5d076163..07ff8e7e88ca 100644
--- a/nixos/modules/services/web-apps/part-db.nix
+++ b/nixos/modules/services/web-apps/part-db.nix
@@ -152,9 +152,9 @@ in
         user = "part-db";
         group = "part-db";
         phpPackage = cfg.phpPackage;
-        phpOptions = ''
-          log_errors = on
-        '';
+        phpOptions = {
+          log_errors = "on";
+        };
         settings = {
           "listen.mode" = lib.mkDefault "0660";
           "listen.owner" = lib.mkDefault "part-db";
diff --git a/nixos/modules/services/web-apps/pixelfed.nix b/nixos/modules/services/web-apps/pixelfed.nix
index 23a63607b8ec..52020ade0e6a 100644
--- a/nixos/modules/services/web-apps/pixelfed.nix
+++ b/nixos/modules/services/web-apps/pixelfed.nix
@@ -335,11 +335,11 @@ in
       inherit user group;
       inherit phpPackage;
 
-      phpOptions = ''
-        post_max_size = ${toString cfg.maxUploadSize}
-        upload_max_filesize = ${toString cfg.maxUploadSize}
+      phpOptions = {
+        post_max_size = cfg.maxUploadSize;
+        upload_max_filesize = cfg.maxUploadSize;
         max_execution_time = 600;
-      '';
+      };
 
       settings = {
         "listen.owner" = user;
diff --git a/nixos/modules/services/web-apps/privatebin.nix b/nixos/modules/services/web-apps/privatebin.nix
index 5fff838b26dd..57cedf9a8be7 100644
--- a/nixos/modules/services/web-apps/privatebin.nix
+++ b/nixos/modules/services/web-apps/privatebin.nix
@@ -153,9 +153,9 @@ in
     services.phpfpm.pools.privatebin = {
       inherit user group;
       phpPackage = pkgs.php83;
-      phpOptions = ''
-        log_errors = on
-      '';
+      phpOptions = {
+        log_errors = "on";
+      };
       settings = {
         "listen.mode" = lib.mkDefault "0660";
         "listen.owner" = lib.mkDefault user;
diff --git a/nixos/modules/services/web-apps/snipe-it.nix b/nixos/modules/services/web-apps/snipe-it.nix
index 315b30c9ced9..6d4bd2efa75c 100644
--- a/nixos/modules/services/web-apps/snipe-it.nix
+++ b/nixos/modules/services/web-apps/snipe-it.nix
@@ -380,10 +380,10 @@ in
 
     services.phpfpm.pools.snipe-it = {
       inherit user group phpPackage;
-      phpOptions = ''
-        post_max_size = ${cfg.maxUploadSize}
-        upload_max_filesize = ${cfg.maxUploadSize}
-      '';
+      phpOptions = {
+        post_max_size = cfg.maxUploadSize;
+        upload_max_filesize = cfg.maxUploadSize;
+      };
       settings = {
         "listen.mode" = "0660";
         "listen.owner" = user;
diff --git a/nixos/modules/services/web-apps/speedtest-tracker.nix b/nixos/modules/services/web-apps/speedtest-tracker.nix
index 310fbb52012b..03c339096624 100644
--- a/nixos/modules/services/web-apps/speedtest-tracker.nix
+++ b/nixos/modules/services/web-apps/speedtest-tracker.nix
@@ -287,9 +287,9 @@ in
     services.phpfpm.pools.speedtest-tracker = {
       inherit user group;
       phpPackage = cfg.package.phpPackage;
-      phpOptions = ''
-        log_errors = on
-      '';
+      phpOptions = {
+        log_errors = "on";
+      };
       settings = {
         "listen.mode" = lib.mkDefault "0660";
         "listen.owner" = lib.mkDefault user;
diff --git a/nixos/modules/services/web-apps/zabbix.nix b/nixos/modules/services/web-apps/zabbix.nix
index 8076361440d7..98d7bf7f3020 100644
--- a/nixos/modules/services/web-apps/zabbix.nix
+++ b/nixos/modules/services/web-apps/zabbix.nix
@@ -280,25 +280,23 @@ in
     services.phpfpm.pools.zabbix = {
       inherit user;
       group = config.services.${cfg.frontend}.group;
-      phpOptions = ''
+      phpOptions = {
         # https://www.zabbix.com/documentation/current/manual/installation/install
-        memory_limit = 128M
-        post_max_size = 16M
-        upload_max_filesize = 2M
-        max_execution_time = 300
-        max_input_time = 300
-        session.auto_start = 0
-        mbstring.func_overload = 0
-        always_populate_raw_post_data = -1
+        memory_limit = "128M";
+        post_max_size = "16M";
+        upload_max_filesize = "2M";
+        max_execution_time = 300;
+        max_input_time = 300;
+        "session.auto_start" = 0;
+        "mbstring.func_overload" = 0;
+        always_populate_raw_post_data = -1;
         # https://bbs.archlinux.org/viewtopic.php?pid=1745214#p1745214
-        session.save_path = ${stateDir}/session
-      ''
-      + optionalString (config.time.timeZone != null) ''
-        date.timezone = "${config.time.timeZone}"
-      ''
-      + optionalString (cfg.database.type == "oracle") ''
-        extension=${pkgs.phpPackages.oci8}/lib/php/extensions/oci8.so
-      '';
+        "session.save_path" = "${stateDir}/session";
+        "date.timezone" = mkIf (config.time.timeZone != null) config.time.timeZone;
+        extension = mkIf (
+          cfg.database.type == "oracle"
+        ) "${pkgs.phpPackages.oci8}/lib/php/extensions/oci8.so";
+      };
       phpEnv.ZABBIX_CONFIG = "${zabbixConfig}";
       settings = {
         "listen.owner" =
diff --git a/nixos/modules/services/web-servers/apache-httpd/default.nix b/nixos/modules/services/web-servers/apache-httpd/default.nix
index f102db4b3c0d..035164030570 100644
--- a/nixos/modules/services/web-servers/apache-httpd/default.nix
+++ b/nixos/modules/services/web-servers/apache-httpd/default.nix
@@ -425,10 +425,19 @@ let
 
   # Generate the PHP configuration file.  Should probably be factored
   # out into a separate module.
+  toPhpIni =
+    v:
+    if isString v then
+      v
+    else
+      generators.toKeyValue { mkKeyValue = generators.mkKeyValueDefault { } " = "; } (
+        filterAttrs (_: v: v != null) v
+      );
+
   phpIni =
     pkgs.runCommand "php.ini"
       {
-        options = cfg.phpOptions;
+        options = toPhpIni cfg.phpOptions;
         preferLocalBuild = true;
       }
       ''
@@ -725,13 +734,40 @@ in
       enablePerl = mkEnableOption "the Perl module (mod_perl)";
 
       phpOptions = mkOption {
-        type = types.lines;
-        default = "";
-        example = ''
-          date.timezone = "CET"
+        type =
+          with types;
+          either lines (
+            attrsOf (
+              nullOr (oneOf [
+                bool
+                int
+                float
+                str
+              ])
+            )
+          );
+        default = { };
+        example = literalExpression ''
+          {
+            "date.timezone" = "CET";
+          }
         '';
         description = ''
-          Options appended to the PHP configuration file {file}`php.ini`.
+          Structured options appended to the PHP configuration file
+          {file}`php.ini`.
+
+          For backwards compatibility, a string in
+          {file}`php.ini` format is also accepted, but deprecated.
+          It will be removed in a future release. Please migrate to
+          the attribute set format:
+
+          ```nix
+          {
+            services.httpd.phpOptions = {
+              "date.timezone" = "CET";
+            };
+          }
+          ```
         '';
       };
 
@@ -836,9 +872,13 @@ in
       }
     ) vhostCertNames;
 
-    warnings = mapAttrsToList (name: hostOpts: ''
-      Using config.services.httpd.virtualHosts."${name}".servedFiles is deprecated and will become unsupported in a future release. Your configuration will continue to work as is but please migrate your configuration to config.services.httpd.virtualHosts."${name}".locations before the 20.09 release of NixOS.
-    '') (filterAttrs (name: hostOpts: hostOpts.servedFiles != [ ]) cfg.virtualHosts);
+    warnings =
+      mapAttrsToList (name: hostOpts: ''
+        Using config.services.httpd.virtualHosts."${name}".servedFiles is deprecated and will become unsupported in a future release. Your configuration will continue to work as is but please migrate your configuration to config.services.httpd.virtualHosts."${name}".locations before the 20.09 release of NixOS.
+      '') (filterAttrs (name: hostOpts: hostOpts.servedFiles != [ ]) cfg.virtualHosts)
+      ++ optional (isString cfg.phpOptions) ''
+        Using a string for `services.httpd.phpOptions` is deprecated and will become unsupported in a future release. Please migrate to the attribute set format, e.g. `services.httpd.phpOptions = { "date.timezone" = "CET"; };`.
+      '';
 
     users.users = optionalAttrs (cfg.user == "wwwrun") {
       wwwrun = {
@@ -898,15 +938,14 @@ in
       };
     };
 
-    services.httpd.phpOptions = ''
-      ; Don't advertise PHP
-      expose_php = off
-    ''
-    + optionalString (config.time.timeZone != null) ''
-
-      ; Apparently PHP doesn't use $TZ.
-      date.timezone = "${config.time.timeZone}"
-    '';
+    services.httpd.phpOptions = {
+      # Don't advertise PHP
+      expose_php = "off";
+    }
+    // optionalAttrs (config.time.timeZone != null) {
+      # Apparently PHP doesn't use $TZ.
+      "date.timezone" = config.time.timeZone;
+    };
 
     services.httpd.extraModules = mkBefore [
       # HTTP authentication mechanisms: basic and digest.
diff --git a/nixos/modules/services/web-servers/phpfpm/default.nix b/nixos/modules/services/web-servers/phpfpm/default.nix
index 50d6e2bd09a9..978859985271 100644
--- a/nixos/modules/services/web-servers/phpfpm/default.nix
+++ b/nixos/modules/services/web-servers/phpfpm/default.nix
@@ -34,8 +34,7 @@ let
     mkKeyValue = generators.mkKeyValueDefault { } " = ";
   };
 
-  toPhpIni =
-    v: if isString v then v else toKeyValue (filterAttrs (_: v: v != null) v);
+  toPhpIni = v: if isString v then v else toKeyValue (filterAttrs (_: v: v != null) v);
 
   # Combine global and pool-specific phpOptions, supporting both the
   # deprecated string format and the new attribute set format, including
@@ -54,6 +53,7 @@ let
       [global]
       ${concatStringsSep "\n" (mapAttrsToList (n: v: "${n} = ${toStr v}") cfg.settings)}
       ${optionalString (cfg.extraConfig != null) cfg.extraConfig}
+
       [${pool}]
       ${concatStringsSep "\n" (mapAttrsToList (n: v: "${n} = ${toStr v}") poolOpts.settings)}
       ${concatStringsSep "\n" (mapAttrsToList (n: v: "env[${n}] = ${toStr v}") poolOpts.phpEnv)}
@@ -116,12 +116,16 @@ let
         phpOptions = mkOption {
           type =
             with types;
-            either lines (attrsOf (nullOr (oneOf [
-              bool
-              int
-              float
-              str
-            ])));
+            either lines (
+              attrsOf (
+                nullOr (oneOf [
+                  bool
+                  int
+                  float
+                  str
+                ])
+              )
+            );
           default = { };
           example = literalExpression ''
             {
@@ -268,12 +272,16 @@ in
       phpOptions = mkOption {
         type =
           with types;
-          either lines (attrsOf (nullOr (oneOf [
-            bool
-            int
-            float
-            str
-          ])));
+          either lines (
+            attrsOf (
+              nullOr (oneOf [
+                bool
+                int
+                float
+                str
+              ])
+            )
+          );
         default = { };
         example = literalExpression ''
           {
