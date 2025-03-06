From: =?utf-8?q?=E0=B9=82=E0=B8=97=E0=B8=AA=E0=B8=BA=E0=B8=95=E0=B8=B1=E0=B8=A5?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/movim: run nixfmt on module
Date: Thu, 06 Mar 2025 16:21:41 +0000
Message-ID: <387633.patch.43c1654cae47@nixpkgs.nixlore.dev>
In-Reply-To: <387633@nixpkgs.nixlore.dev>
References: <387633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387633/commits/43c1654cae47cbf987cb63758c06245fa95c1e3b
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This 711-line file was expanded into 817-line file by nixfmt.
Readability was hurt as now I can’t see as much in my editor at a time;
this directly makes editing & reviewing slower as reading is harder. I
am upset about this change.
---
 nixos/modules/services/web-apps/movim.nix | 592 +++++++++++++---------
 1 file changed, 349 insertions(+), 243 deletions(-)

diff --git a/nixos/modules/services/web-apps/movim.nix b/nixos/modules/services/web-apps/movim.nix
index 78efbcf7b1b2..6907eb8796a8 100644
--- a/nixos/modules/services/web-apps/movim.nix
+++ b/nixos/modules/services/web-apps/movim.nix
@@ -1,4 +1,9 @@
-{ config, lib, pkgs, ... }:
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
 
 let
   inherit (lib)
@@ -28,97 +33,123 @@ let
     "opcache.fast_shutdown" = 1;
   };
 
-  phpCfg = generators.toKeyValue
-    { mkKeyValue = generators.mkKeyValueDefault { } " = "; }
-    (defaultPHPCfg // cfg.phpCfg);
+  phpCfg = generators.toKeyValue { mkKeyValue = generators.mkKeyValueDefault { } " = "; } (
+    defaultPHPCfg // cfg.phpCfg
+  );
 
   podConfigFlags =
     let
       bevalue = a: lib.escapeShellArg (generators.mkValueStringDefault { } a);
     in
-    lib.concatStringsSep " "
-      (lib.attrsets.foldlAttrs
-        (acc: k: v: acc ++ lib.optional (v != null) "--${k}=${bevalue v}")
-        [ ]
-        cfg.podConfig);
+    lib.concatStringsSep " " (
+      lib.attrsets.foldlAttrs (
+        acc: k: v:
+        acc ++ lib.optional (v != null) "--${k}=${bevalue v}"
+      ) [ ] cfg.podConfig
+    );
 
   package =
     let
-      p = cfg.package.override
-        ({
+      p = cfg.package.override (
+        {
           inherit phpCfg;
           withPgsql = cfg.database.type == "pgsql";
           withMysql = cfg.database.type == "mysql";
           inherit (cfg) minifyStaticFiles;
-        } // lib.optionalAttrs (lib.isAttrs cfg.minifyStaticFiles) (with cfg.minifyStaticFiles; {
-          esbuild = esbuild.package;
-          lightningcss = lightningcss.package;
-          scour = scour.package;
-        }));
+        }
+        // lib.optionalAttrs (lib.isAttrs cfg.minifyStaticFiles) (
+          with cfg.minifyStaticFiles;
+          {
+            esbuild = esbuild.package;
+            lightningcss = lightningcss.package;
+            scour = scour.package;
+          }
+        )
+      );
     in
-    p.overrideAttrs (finalAttrs: prevAttrs:
+    p.overrideAttrs (
+      finalAttrs: prevAttrs:
       let
         appDir = "$out/share/php/${finalAttrs.pname}";
 
-        stateDirectories = /* sh */ ''
-          # Symlinking in our state directories
-          rm -rf $out/{.env,cache} ${appDir}/{log,public/cache}
-          ln -s ${cfg.dataDir}/.env ${appDir}/.env
-          ln -s ${cfg.dataDir}/public/cache ${appDir}/public/cache
-          ln -s ${cfg.logDir} ${appDir}/log
-          ln -s ${cfg.runtimeDir}/cache ${appDir}/cache
-        '';
+        stateDirectories = # sh
+          ''
+            # Symlinking in our state directories
+            rm -rf $out/{.env,cache} ${appDir}/{log,public/cache}
+            ln -s ${cfg.dataDir}/.env ${appDir}/.env
+            ln -s ${cfg.dataDir}/public/cache ${appDir}/public/cache
+            ln -s ${cfg.logDir} ${appDir}/log
+            ln -s ${cfg.runtimeDir}/cache ${appDir}/cache
+          '';
 
-        exposeComposer = /* sh */ ''
-          # Expose PHP Composer for scripts
-          mkdir -p $out/bin
-          echo "#!${lib.getExe pkgs.dash}" > $out/bin/movim-composer
-          echo "${finalAttrs.php.packages.composer}/bin/composer --working-dir="${appDir}" \"\$@\"" >> $out/bin/movim-composer
-          chmod +x $out/bin/movim-composer
-        '';
+        exposeComposer = # sh
+          ''
+            # Expose PHP Composer for scripts
+            mkdir -p $out/bin
+            echo "#!${lib.getExe pkgs.dash}" > $out/bin/movim-composer
+            echo "${finalAttrs.php.packages.composer}/bin/composer --working-dir="${appDir}" \"\$@\"" >> $out/bin/movim-composer
+            chmod +x $out/bin/movim-composer
+          '';
 
-        podConfigInputDisableReplace = lib.optionalString (podConfigFlags != "")
-          (lib.concatStringsSep "\n"
-            (lib.attrsets.foldlAttrs
-              (acc: k: v:
-                acc ++ lib.optional (v != null)
+        podConfigInputDisableReplace = lib.optionalString (podConfigFlags != "") (
+          lib.concatStringsSep "\n" (
+            lib.attrsets.foldlAttrs (
+              acc: k: v:
+              acc
+              ++
+                lib.optional (v != null)
                   # Disable all Admin panel options that were set in the
                   # `cfg.podConfig` to prevent confusing situtions where the
                   # values are rewritten on server reboot
-                  /* sh */ ''
-                  substituteInPlace ${appDir}/app/Widgets/AdminMain/adminmain.tpl \
-                    --replace-warn 'name="${k}"' 'name="${k}" readonly'
-                '')
-              [ ]
-              cfg.podConfig));
+                  # sh
+                  ''
+                    substituteInPlace ${appDir}/app/Widgets/AdminMain/adminmain.tpl \
+                      --replace-warn 'name="${k}"' 'name="${k}" readonly'
+                  ''
+            ) [ ] cfg.podConfig
+          )
+        );
 
         precompressStaticFilesJobs =
           let
             inherit (cfg.precompressStaticFiles) brotli gzip;
 
-            findTextFileNames = lib.concatStringsSep " -o "
-              (builtins.map (n: ''-iname "*.${n}"'')
-                [ "css" "ini" "js" "json" "manifest" "mjs" "svg" "webmanifest" ]);
+            findTextFileNames = lib.concatStringsSep " -o " (
+              builtins.map (n: ''-iname "*.${n}"'') [
+                "css"
+                "ini"
+                "js"
+                "json"
+                "manifest"
+                "mjs"
+                "svg"
+                "webmanifest"
+              ]
+            );
           in
           lib.concatStringsSep "\n" [
-            (lib.optionalString brotli.enable /* sh */ ''
-              echo -n "Precompressing static files with Brotli …"
-              find ${appDir}/public -type f ${findTextFileNames} -print0 \
-                | xargs -0 -n 1 -P $NIX_BUILD_CORES ${pkgs.writeShellScript "movim_precompress_broti" ''
+            (lib.optionalString brotli.enable # sh
+              ''
+                echo -n "Precompressing static files with Brotli …"
+                find ${appDir}/public -type f ${findTextFileNames} -print0 \
+                  | xargs -0 -n 1 -P $NIX_BUILD_CORES ${pkgs.writeShellScript "movim_precompress_broti" ''
                     file="$1"
                     ${lib.getExe brotli.package} --keep --quality=${builtins.toString brotli.compressionLevel} --output=$file.br $file
                   ''}
-              echo " done."
-            '')
-            (lib.optionalString gzip.enable /* sh */ ''
-              echo -n "Precompressing static files with Gzip …"
-              find ${appDir}/public -type f ${findTextFileNames} -print0 \
-                | xargs -0 -n 1 -P $NIX_BUILD_CORES ${pkgs.writeShellScript "movim_precompress_gzip" ''
+                echo " done."
+              ''
+            )
+            (lib.optionalString gzip.enable # sh
+              ''
+                echo -n "Precompressing static files with Gzip …"
+                find ${appDir}/public -type f ${findTextFileNames} -print0 \
+                  | xargs -0 -n 1 -P $NIX_BUILD_CORES ${pkgs.writeShellScript "movim_precompress_gzip" ''
                     file="$1"
                     ${lib.getExe gzip.package} -c -${builtins.toString gzip.compressionLevel} $file > $file.gz
                   ''}
-              echo " done."
-            '')
+                echo " done."
+              ''
+            )
           ];
       in
       {
@@ -129,7 +160,8 @@ let
           podConfigInputDisableReplace
           precompressStaticFilesJobs
         ];
-      });
+      }
+    );
 
   configFile = pipe cfg.settings [
     (filterAttrsRecursive (_: v: v != null))
@@ -141,10 +173,12 @@ let
   fpm = config.services.phpfpm.pools.${pool};
   phpExecutionUnit = "phpfpm-${pool}";
 
-  dbService = {
-    "postgresql" = "postgresql.service";
-    "mysql" = "mysql.service";
-  }.${cfg.database.type};
+  dbService =
+    {
+      "postgresql" = "postgresql.service";
+      "mysql" = "mysql.service";
+    }
+    .${cfg.database.type};
 in
 {
   options.services = {
@@ -154,7 +188,13 @@ in
       phpPackage = mkPackageOption pkgs "php" { };
 
       phpCfg = mkOption {
-        type = with types; attrsOf (oneOf [ int str bool ]);
+        type =
+          with types;
+          attrsOf (oneOf [
+            int
+            str
+            bool
+          ]);
         defaultText = literalExpression (generators.toPretty { } defaultPHPCfg);
         default = { };
         description = "Extra PHP INI options such as `memory_limit`, `max_execution_time`, etc.";
@@ -214,69 +254,73 @@ in
       };
 
       minifyStaticFiles = mkOption {
-        type = with types; either bool (submodule {
-          options = {
-            script = mkOption {
-              type = types.submodule {
-                options = {
-                  enable = mkEnableOption "Script minification";
-                  package = mkPackageOption pkgs "esbuild" { };
-                  target = mkOption {
-                    type = with types; nullOr nonEmptyStr;
-                    default = null;
+        type =
+          with types;
+          either bool (submodule {
+            options = {
+              script = mkOption {
+                type = types.submodule {
+                  options = {
+                    enable = mkEnableOption "Script minification";
+                    package = mkPackageOption pkgs "esbuild" { };
+                    target = mkOption {
+                      type = with types; nullOr nonEmptyStr;
+                      default = null;
+                    };
                   };
                 };
               };
-            };
-            style = mkOption {
-              type = types.submodule {
-                options = {
-                  enable = mkEnableOption "Script minification";
-                  package = mkPackageOption pkgs "lightningcss" { };
-                  target = mkOption {
-                    type = with types; nullOr nonEmptyStr;
-                    default = null;
+              style = mkOption {
+                type = types.submodule {
+                  options = {
+                    enable = mkEnableOption "Script minification";
+                    package = mkPackageOption pkgs "lightningcss" { };
+                    target = mkOption {
+                      type = with types; nullOr nonEmptyStr;
+                      default = null;
+                    };
                   };
                 };
               };
-            };
-            svg = mkOption {
-              type = types.submodule {
-                options = {
-                  enable = mkEnableOption "SVG minification";
-                  package = mkPackageOption pkgs "scour" { };
+              svg = mkOption {
+                type = types.submodule {
+                  options = {
+                    enable = mkEnableOption "SVG minification";
+                    package = mkPackageOption pkgs "scour" { };
+                  };
                 };
               };
             };
-          };
-        });
+          });
         default = true;
         description = "Do minification on public static files";
       };
 
       precompressStaticFiles = mkOption {
-        type = with types; submodule {
-          options = {
-            brotli = {
-              enable = mkEnableOption "Brotli precompression";
-              package = mkPackageOption pkgs "brotli" { };
-              compressionLevel = mkOption {
-                type = types.ints.between 0 11;
-                default = 11;
-                description = "Brotli compression level";
+        type =
+          with types;
+          submodule {
+            options = {
+              brotli = {
+                enable = mkEnableOption "Brotli precompression";
+                package = mkPackageOption pkgs "brotli" { };
+                compressionLevel = mkOption {
+                  type = types.ints.between 0 11;
+                  default = 11;
+                  description = "Brotli compression level";
+                };
               };
-            };
-            gzip = {
-              enable = mkEnableOption "Gzip precompression";
-              package = mkPackageOption pkgs "gzip" { };
-              compressionLevel = mkOption {
-                type = types.ints.between 1 9;
-                default = 9;
-                description = "Gzip compression level";
+              gzip = {
+                enable = mkEnableOption "Gzip precompression";
+                package = mkPackageOption pkgs "gzip" { };
+                compressionLevel = mkOption {
+                  type = types.ints.between 1 9;
+                  default = 9;
+                  description = "Gzip compression level";
+                };
               };
             };
           };
-        };
         default = {
           brotli.enable = true;
           gzip.enable = false;
@@ -362,7 +406,15 @@ in
       };
 
       settings = mkOption {
-        type = with types; attrsOf (nullOr (oneOf [ int str bool ]));
+        type =
+          with types;
+          attrsOf (
+            nullOr (oneOf [
+              int
+              str
+              bool
+            ])
+          );
         default = { };
         description = ".env settings for Movim. Secrets should use `secretFile` option instead. `null`s will be culled.";
       };
@@ -375,7 +427,10 @@ in
 
       database = {
         type = mkOption {
-          type = types.enum [ "mysql" "postgresql" ];
+          type = types.enum [
+            "mysql"
+            "postgresql"
+          ];
           example = "mysql";
           default = "postgresql";
           description = "Database engine to use.";
@@ -401,20 +456,27 @@ in
       };
 
       nginx = mkOption {
-        type = with types; nullOr (submodule
-          (import ../web-servers/nginx/vhost-options.nix {
-            inherit config lib;
-          }));
+        type =
+          with types;
+          nullOr (
+            submodule (
+              import ../web-servers/nginx/vhost-options.nix {
+                inherit config lib;
+              }
+            )
+          );
         default = null;
-        example = lib.literalExpression /* nginx */ ''
-          {
-            serverAliases = [
-              "pics.''${config.networking.domain}"
-            ];
-            enableACME = true;
-            forceHttps = true;
-          }
-        '';
+        example =
+          lib.literalExpression # nginx
+            ''
+              {
+                serverAliases = [
+                  "pics.''${config.networking.domain}"
+                ];
+                enableACME = true;
+                forceHttps = true;
+              }
+            '';
         description = ''
           With this option, you can customize an nginx virtual host which already has sensible defaults for Movim.
           Set to `{ }` if you do not need any customization to the virtual host.
@@ -424,7 +486,13 @@ in
       };
 
       poolConfig = mkOption {
-        type = with types; attrsOf (oneOf [ int str bool ]);
+        type =
+          with types;
+          attrsOf (oneOf [
+            int
+            str
+            bool
+          ]);
         default = { };
         description = "Options for Movim’s PHP-FPM pool.";
       };
@@ -435,14 +503,16 @@ in
     environment.systemPackages = [ cfg.package ];
 
     users = {
-      users = {
-        movim = mkIf (cfg.user == "movim") {
-          isSystemUser = true;
-          group = cfg.group;
+      users =
+        {
+          movim = mkIf (cfg.user == "movim") {
+            isSystemUser = true;
+            group = cfg.group;
+          };
+        }
+        // lib.optionalAttrs (cfg.nginx != null) {
+          "${config.services.nginx.user}".extraGroups = [ cfg.group ];
         };
-      } // lib.optionalAttrs (cfg.nginx != null) {
-        "${config.services.nginx.user}".extraGroups = [ cfg.group ];
-      };
       groups = {
         ${cfg.group} = { };
       };
@@ -459,10 +529,12 @@ in
             DAEMON_VERBOSE = cfg.verbose;
           }
           (mkIf cfg.database.createLocally {
-            DB_DRIVER = {
-              "postgresql" = "pgsql";
-              "mysql" = "mysql";
-            }.${cfg.database.type};
+            DB_DRIVER =
+              {
+                "postgresql" = "pgsql";
+                "mysql" = "mysql";
+              }
+              .${cfg.database.type};
             DB_HOST = "localhost";
             DB_PORT = config.services.${cfg.database.type}.settings.port;
             DB_DATABASE = cfg.database.name;
@@ -484,16 +556,17 @@ in
         };
       };
 
-      nginx = mkIf (cfg.nginx != null)
-        {
+      nginx =
+        mkIf (cfg.nginx != null) {
           enable = true;
           recommendedOptimisation = mkDefault true;
           recommendedProxySettings = true;
           # TODO: recommended cache options already in Nginx⁇
-          appendHttpConfig = /* nginx */ ''
-            fastcgi_cache_path /tmp/nginx_cache levels=1:2 keys_zone=nginx_cache:100m inactive=60m;
-            fastcgi_cache_key "$scheme$request_method$host$request_uri";
-          '';
+          appendHttpConfig = # nginx
+            ''
+              fastcgi_cache_path /tmp/nginx_cache levels=1:2 keys_zone=nginx_cache:100m inactive=60m;
+              fastcgi_cache_key "$scheme$request_method$host$request_uri";
+            '';
           virtualHosts."${cfg.domain}" = mkMerge [
             cfg.nginx
             {
@@ -501,94 +574,110 @@ in
               locations = {
                 "/favicon.ico" = {
                   priority = 100;
-                  extraConfig = /* nginx */ ''
-                    access_log off;
-                    log_not_found off;
-                  '';
+                  extraConfig = # nginx
+                    ''
+                      access_log off;
+                      log_not_found off;
+                    '';
                 };
                 "/robots.txt" = {
                   priority = 100;
-                  extraConfig = /* nginx */ ''
-                    access_log off;
-                    log_not_found off;
-                  '';
+                  extraConfig = # nginx
+                    ''
+                      access_log off;
+                      log_not_found off;
+                    '';
                 };
                 "~ /\\.(?!well-known).*" = {
                   priority = 210;
-                  extraConfig = /* nginx */ ''
-                    deny all;
-                  '';
+                  extraConfig = # nginx
+                    ''
+                      deny all;
+                    '';
                 };
                 # Ask nginx to cache every URL starting with "/picture"
                 "/picture" = {
                   priority = 400;
                   tryFiles = "$uri $uri/ /index.php$is_args$args";
-                  extraConfig = /* nginx */ ''
-                    set $no_cache 0; # Enable cache only there
-                  '';
+                  extraConfig = # nginx
+                    ''
+                      set $no_cache 0; # Enable cache only there
+                    '';
                 };
                 "/" = {
                   priority = 490;
                   tryFiles = "$uri $uri/ /index.php$is_args$args";
-                  extraConfig = /* nginx */ ''
-                    # https://github.com/movim/movim/issues/314
-                    add_header Content-Security-Policy "default-src 'self'; img-src 'self' aesgcm: https:; media-src 'self' aesgcm: https:; script-src 'self' 'unsafe-eval' 'unsafe-inline'; style-src 'self' 'unsafe-inline';";
-                    set $no_cache 1;
-                  '';
+                  extraConfig = # nginx
+                    ''
+                      # https://github.com/movim/movim/issues/314
+                      add_header Content-Security-Policy "default-src 'self'; img-src 'self' aesgcm: https:; media-src 'self' aesgcm: https:; script-src 'self' 'unsafe-eval' 'unsafe-inline'; style-src 'self' 'unsafe-inline';";
+                      set $no_cache 1;
+                    '';
                 };
                 "~ \\.php$" = {
                   priority = 500;
                   tryFiles = "$uri =404";
-                  extraConfig = /* nginx */ ''
-                    include ${config.services.nginx.package}/conf/fastcgi.conf;
-                    add_header X-Cache $upstream_cache_status;
-                    fastcgi_ignore_headers "Cache-Control" "Expires" "Set-Cookie";
-                    fastcgi_cache nginx_cache;
-                    fastcgi_cache_valid any 7d;
-                    fastcgi_cache_bypass $no_cache;
-                    fastcgi_no_cache $no_cache;
-                    fastcgi_split_path_info ^(.+\.php)(/.+)$;
-                    fastcgi_index index.php;
-                    fastcgi_pass unix:${fpm.socket};
-                  '';
+                  extraConfig = # nginx
+                    ''
+                      include ${config.services.nginx.package}/conf/fastcgi.conf;
+                      add_header X-Cache $upstream_cache_status;
+                      fastcgi_ignore_headers "Cache-Control" "Expires" "Set-Cookie";
+                      fastcgi_cache nginx_cache;
+                      fastcgi_cache_valid any 7d;
+                      fastcgi_cache_bypass $no_cache;
+                      fastcgi_no_cache $no_cache;
+                      fastcgi_split_path_info ^(.+\.php)(/.+)$;
+                      fastcgi_index index.php;
+                      fastcgi_pass unix:${fpm.socket};
+                    '';
                 };
                 "/ws/" = {
                   priority = 900;
                   proxyPass = "http://${cfg.settings.DAEMON_INTERFACE}:${builtins.toString cfg.port}/";
                   proxyWebsockets = true;
                   recommendedProxySettings = true;
-                  extraConfig = /* nginx */ ''
-                    proxy_set_header X-Forwarded-Proto $scheme;
-                    proxy_redirect off;
-                  '';
+                  extraConfig = # nginx
+                    ''
+                      proxy_set_header X-Forwarded-Proto $scheme;
+                      proxy_redirect off;
+                    '';
                 };
               };
-              extraConfig = /* ngnix */ ''
-                index index.php;
-              '';
+              extraConfig = # ngnix
+                ''
+                  index index.php;
+                '';
             }
           ];
         }
-      // lib.optionalAttrs (cfg.precompressStaticFiles.gzip.enable) { recommendedGzipSettings = mkDefault true; }
-      // lib.optionalAttrs (cfg.precompressStaticFiles.brotli.enable) { recommendedBrotliSettings = mkDefault true; };
+        // lib.optionalAttrs (cfg.precompressStaticFiles.gzip.enable) {
+          recommendedGzipSettings = mkDefault true;
+        }
+        // lib.optionalAttrs (cfg.precompressStaticFiles.brotli.enable) {
+          recommendedBrotliSettings = mkDefault true;
+        };
 
       mysql = mkIf (cfg.database.createLocally && cfg.database.type == "mysql") {
         enable = mkDefault true;
         package = mkDefault pkgs.mariadb;
         ensureDatabases = [ cfg.database.name ];
-        ensureUsers = [{
-          name = cfg.database.user;
-          ensureDBOwnership = true;
-        }];
+        ensureUsers = [
+          {
+            name = cfg.database.user;
+            ensureDBOwnership = true;
+          }
+        ];
       };
 
       postgresql = mkIf (cfg.database.createLocally && cfg.database.type == "postgresql") {
         enable = mkDefault true;
         ensureDatabases = [ cfg.database.name ];
-        ensureUsers = [{
-          name = cfg.database.user;
-          ensureDBOwnership = true;
-        }];
+        ensureUsers = [
+          {
+            name = cfg.database.user;
+            ensureDBOwnership = true;
+          }
+        ];
         authentication = ''
           host ${cfg.database.name} ${cfg.database.user} localhost trust
         '';
@@ -596,10 +685,7 @@ in
 
       phpfpm.pools.${pool} =
         let
-          socketOwner =
-            if (cfg.nginx != null)
-            then config.services.nginx.user
-            else cfg.user;
+          socketOwner = if (cfg.nginx != null) then config.services.nginx.user else cfg.user;
         in
         {
           phpPackage = package.php;
@@ -629,56 +715,59 @@ in
         after = lib.optional cfg.database.createLocally dbService;
         requires = lib.optional cfg.database.createLocally dbService;
 
-        serviceConfig = {
-          Type = "oneshot";
-          User = cfg.user;
-          Group = cfg.group;
-          UMask = "077";
-        } // lib.optionalAttrs (cfg.secretFile != null) {
-          LoadCredential = "env-secrets:${cfg.secretFile}";
-        };
+        serviceConfig =
+          {
+            Type = "oneshot";
+            User = cfg.user;
+            Group = cfg.group;
+            UMask = "077";
+          }
+          // lib.optionalAttrs (cfg.secretFile != null) {
+            LoadCredential = "env-secrets:${cfg.secretFile}";
+          };
 
-        script = /* sh */ ''
-          # Env vars
-          rm -f ${cfg.dataDir}/.env
-          cp --no-preserve=all ${configFile} ${cfg.dataDir}/.env
-          echo -e '\n' >> ${cfg.dataDir}/.env
-          if [[ -f "$CREDENTIALS_DIRECTORY/env-secrets"  ]]; then
-            cat "$CREDENTIALS_DIRECTORY/env-secrets" >> ${cfg.dataDir}/.env
-            echo -e '\n' >> ${cfg.dataDir}/.env
-          fi
-
-          # Caches, logs
-          mkdir -p ${cfg.dataDir}/public/cache ${cfg.logDir} ${cfg.runtimeDir}/cache
-          chmod -R ug+rw ${cfg.dataDir}/public/cache
-          chmod -R ug+rw ${cfg.logDir}
-          chmod -R ug+rwx ${cfg.runtimeDir}/cache
-
-          # Migrations
-          MOVIM_VERSION="${package.version}"
-          if [[ ! -f "${cfg.dataDir}/.migration-version" ]] || [[ "$MOVIM_VERSION" != "$(<${cfg.dataDir}/.migration-version)" ]]; then
-            ${package}/bin/movim-composer movim:migrate && echo $MOVIM_VERSION > ${cfg.dataDir}/.migration-version
-          fi
-        ''
-        + lib.optionalString (podConfigFlags != "") (
-          let
-            flags = lib.concatStringsSep " "
-              ([ "--no-interaction" ]
-                ++ lib.optional cfg.debug "-vvv"
-                ++ lib.optional (!cfg.debug && cfg.verbose) "-v");
-          in
+        script = # sh
           ''
-            ${lib.getExe package} config ${podConfigFlags}
+            # Env vars
+            rm -f ${cfg.dataDir}/.env
+            cp --no-preserve=all ${configFile} ${cfg.dataDir}/.env
+            echo -e '\n' >> ${cfg.dataDir}/.env
+            if [[ -f "$CREDENTIALS_DIRECTORY/env-secrets"  ]]; then
+              cat "$CREDENTIALS_DIRECTORY/env-secrets" >> ${cfg.dataDir}/.env
+              echo -e '\n' >> ${cfg.dataDir}/.env
+            fi
+
+            # Caches, logs
+            mkdir -p ${cfg.dataDir}/public/cache ${cfg.logDir} ${cfg.runtimeDir}/cache
+            chmod -R ug+rw ${cfg.dataDir}/public/cache
+            chmod -R ug+rw ${cfg.logDir}
+            chmod -R ug+rwx ${cfg.runtimeDir}/cache
+
+            # Migrations
+            MOVIM_VERSION="${package.version}"
+            if [[ ! -f "${cfg.dataDir}/.migration-version" ]] || [[ "$MOVIM_VERSION" != "$(<${cfg.dataDir}/.migration-version)" ]]; then
+              ${package}/bin/movim-composer movim:migrate && echo $MOVIM_VERSION > ${cfg.dataDir}/.migration-version
+            fi
           ''
-        );
+          + lib.optionalString (podConfigFlags != "") (
+            let
+              flags = lib.concatStringsSep " " (
+                [ "--no-interaction" ]
+                ++ lib.optional cfg.debug "-vvv"
+                ++ lib.optional (!cfg.debug && cfg.verbose) "-v"
+              );
+            in
+            ''
+              ${lib.getExe package} config ${podConfigFlags}
+            ''
+          );
       };
 
       services.movim = {
         description = "Movim daemon";
         wantedBy = [ "multi-user.target" ];
         after = [ "movim-data-setup.service" ];
-        requires = [ "movim-data-setup.service" ]
-          ++ lib.optional cfg.database.createLocally dbService;
+        requires = [ "movim-data-setup.service" ] ++ lib.optional cfg.database.createLocally dbService;
         environment = {
           PUBLIC_URL = "//${cfg.domain}";
           WS_PORT = builtins.toString cfg.port;
@@ -694,17 +783,34 @@ in
 
       services.${phpExecutionUnit} = {
         after = [ "movim-data-setup.service" ];
-        requires = [ "movim-data-setup.service" ]
-          ++ lib.optional cfg.database.createLocally dbService;
+        requires = [ "movim-data-setup.service" ] ++ lib.optional cfg.database.createLocally dbService;
       };
 
       tmpfiles.settings."10-movim" = with cfg; {
-        "${dataDir}".d = { inherit user group; mode = "0710"; };
-        "${dataDir}/public".d = { inherit user group; mode = "0750"; };
-        "${dataDir}/public/cache".d = { inherit user group; mode = "0750"; };
-        "${runtimeDir}".d = { inherit user group; mode = "0700"; };
-        "${runtimeDir}/cache".d = { inherit user group; mode = "0700"; };
-        "${logDir}".d = { inherit user group; mode = "0700"; };
+        "${dataDir}".d = {
+          inherit user group;
+          mode = "0710";
+        };
+        "${dataDir}/public".d = {
+          inherit user group;
+          mode = "0750";
+        };
+        "${dataDir}/public/cache".d = {
+          inherit user group;
+          mode = "0750";
+        };
+        "${runtimeDir}".d = {
+          inherit user group;
+          mode = "0700";
+        };
+        "${runtimeDir}/cache".d = {
+          inherit user group;
+          mode = "0700";
+        };
+        "${logDir}".d = {
+          inherit user group;
+          mode = "0700";
+        };
       };
     };
   };
