From: "Savyasachee Jha" <genghizkhan91@hawkradius.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/bookstack: refactored to comply with RFC42 and changed structure to take advantage of laravel caching
Date: Tue, 11 Mar 2025 20:27:04 +0000
Message-ID: <389071.patch.c75204d91186@nixpkgs.nixlore.dev>
In-Reply-To: <389071@nixpkgs.nixlore.dev>
References: <389071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389071/commits/c75204d911866f524af478cedaac98e018344756
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/bookstack.nix | 699 +++++++++---------
 1 file changed, 336 insertions(+), 363 deletions(-)

diff --git a/nixos/modules/services/web-apps/bookstack.nix b/nixos/modules/services/web-apps/bookstack.nix
index 9e125ffa4a18..499157b7d516 100644
--- a/nixos/modules/services/web-apps/bookstack.nix
+++ b/nixos/modules/services/web-apps/bookstack.nix
@@ -1,76 +1,223 @@
 {
+  pkgs,
   config,
   lib,
-  pkgs,
   ...
 }:
 
-with lib;
-
 let
   cfg = config.services.bookstack;
-  bookstack = cfg.package.override {
-    dataDir = cfg.dataDir;
-  };
-  db = cfg.database;
-  mail = cfg.mail;
 
   user = cfg.user;
   group = cfg.group;
 
-  # shell script for local administration
-  artisan = pkgs.writeScriptBin "bookstack" ''
-    #! ${pkgs.runtimeShell}
-    cd ${bookstack}
-    sudo=exec
-    if [[ "$USER" != ${user} ]]; then
-      sudo='exec /run/wrappers/bin/sudo -u ${user}'
-    fi
-    $sudo ${pkgs.php}/bin/php artisan $*
+  defaultUser = "bookstack";
+  defaultGroup = "bookstack";
+
+  artisan = "${cfg.package}/artisan";
+
+  env-file-values = lib.attrsets.mapAttrs' (
+    n: v: lib.attrsets.nameValuePair (lib.strings.removeSuffix "_FILE" n) v
+  ) (lib.attrsets.filterAttrs (n: v: lib.strings.hasSuffix "_FILE" n) cfg.settings);
+  env-nonfile-values = lib.attrsets.filterAttrs (n: v: !lib.strings.hasSuffix "_FILE" n) cfg.settings;
+
+  bookstack-maintenance = pkgs.writeShellScript "bookstack-maintenance.sh" ''
+    set -a
+    ${lib.strings.toShellVars env-nonfile-values}
+    ${lib.strings.concatLines (
+      lib.attrsets.mapAttrsToList (n: v: "${n}=\"$(< ${v})\"") env-file-values
+    )}
+    set +a
+    ${artisan} optimize:clear
+    rm ${cfg.dataDir}/cache/*.php
+    ${artisan} package:discover
+    ${artisan} migrate --force
+    ${artisan} view:cache
+    ${artisan} route:cache
+    ${artisan} config:cache
   '';
 
-  tlsEnabled = cfg.nginx.addSSL || cfg.nginx.forceSSL || cfg.nginx.onlySSL || cfg.nginx.enableACME;
+  commonServiceConfig = {
+    Type = "oneshot";
+    User = user;
+    Group = group;
+    StateDirectory = "bookstack";
+    ReadWritePaths = [ cfg.dataDir ];
+    WorkingDirectory = cfg.package;
+    PrivateTmp = true;
+    PrivateDevices = true;
+    CapabilityBoundingSet = "";
+    AmbientCapabilities = "";
+    ProtectSystem = "strict";
+    ProtectKernelTunables = true;
+    ProtectKernelModules = true;
+    ProtectControlGroups = true;
+    ProtectClock = true;
+    ProtectHostname = true;
+    ProtectHome = "tmpfs";
+    ProtectKernelLogs = true;
+    ProtectProc = "invisible";
+    ProcSubset = "pid";
+    PrivateNetwork = false;
+    RestrictAddressFamilies = "AF_INET AF_INET6 AF_UNIX";
+    SystemCallArchitectures = "native";
+    SystemCallFilter = [
+      "@system-service @resources"
+      "~@obsolete @privileged"
+    ];
+    RestrictSUIDSGID = true;
+    RemoveIPC = true;
+    NoNewPrivileges = true;
+    RestrictRealtime = true;
+    RestrictNamespaces = true;
+    LockPersonality = true;
+    PrivateUsers = true;
+  };
 
 in
 {
   imports = [
-    (mkRemovedOptionModule [
+    (lib.mkRemovedOptionModule [
       "services"
       "bookstack"
       "extraConfig"
-    ] "Use services.bookstack.config instead.")
-    (mkRemovedOptionModule [
+    ] "Use services.bookstack.settings instead.")
+    (lib.mkRemovedOptionModule [
+      "services"
+      "bookstack"
+      "config"
+    ] "Use services.bookstack.settings instead.")
+    (lib.mkRemovedOptionModule [
       "services"
       "bookstack"
       "cacheDir"
     ] "The cache directory is now handled automatically.")
+    (lib.mkRemovedOptionModule [
+      "services"
+      "bookstack"
+      "appKeyFile"
+    ] "Use services.bookstack.settings.APP_KEY_FILE instead.")
+    (lib.mkRemovedOptionModule [
+      "services"
+      "bookstack"
+      "appURL"
+    ] "Use services.bookstack.settings.APP_URL instead.")
+    (lib.mkRemovedOptionModule [
+      "services"
+      "bookstack"
+      "database"
+      "host"
+    ] "Use services.bookstack.settings.DB_HOST instead.")
+    (lib.mkRemovedOptionModule [
+      "services"
+      "bookstack"
+      "database"
+      "port"
+    ] "Use services.bookstack.settings.DB_PORT instead.")
+    (lib.mkRemovedOptionModule [
+      "services"
+      "bookstack"
+      "database"
+      "passwordFile"
+    ] "Use services.bookstack.settings.DB_PASSWORD_FILE instead.")
+    (lib.mkRemovedOptionModule [
+      "services"
+      "bookstack"
+      "database"
+      "name"
+    ] "Use services.bookstack.settings.DB_DATABASE instead.")
+    (lib.mkRemovedOptionModule [
+      "services"
+      "bookstack"
+      "database"
+      "user"
+    ] "Use services.bookstack.settings.DB_USERNAME instead.")
+    (lib.mkRemovedOptionModule [
+      "services"
+      "bookstack"
+      "database"
+      "createLocally"
+    ] "This option is deprecated. Please create your database manually.")
+    (lib.mkRemovedOptionModule [
+      "services"
+      "bookstack"
+      "mail"
+      "host"
+    ] "Use services.bookstack.settings.MAIL_HOST instead.")
+    (lib.mkRemovedOptionModule [
+      "services"
+      "bookstack"
+      "mail"
+      "port"
+    ] "Use services.bookstack.settings.MAIL_PORT instead.")
+    (lib.mkRemovedOptionModule [
+      "services"
+      "bookstack"
+      "mail"
+      "passwordFile"
+    ] "Use services.bookstack.settings.MAIL_PASSWORD_FILE instead.")
+    (lib.mkRemovedOptionModule [
+      "services"
+      "bookstack"
+      "mail"
+      "name"
+    ] "Use services.bookstack.settings.MAIL_DATABASE instead.")
+    (lib.mkRemovedOptionModule [
+      "services"
+      "bookstack"
+      "mail"
+      "user"
+    ] "Use services.bookstack.settings.MAIL_USERNAME instead.")
+    (lib.mkRemovedOptionModule [
+      "services"
+      "bookstack"
+      "mail"
+      "driver"
+    ] "Use services.bookstack.settings.MAIL_DRIVER instead.")
+    (lib.mkRemovedOptionModule [
+      "services"
+      "bookstack"
+      "mail"
+      "fromName"
+    ] "Use services.bookstack.settings.MAIL_FROM_NAME instead.")
+    (lib.mkRemovedOptionModule [
+      "services"
+      "bookstack"
+      "mail"
+      "from"
+    ] "Use services.bookstack.settings.MAIL_FROM instead.")
+    (lib.mkRemovedOptionModule [
+      "services"
+      "bookstack"
+      "mail"
+      "encryption"
+    ] "Use services.bookstack.settings.MAIL_ENCRYPTION instead.")
   ];
 
   options.services.bookstack = {
-    enable = mkEnableOption "BookStack";
-
-    package = mkPackageOption pkgs "bookstack" { };
-
-    user = mkOption {
-      default = "bookstack";
-      description = "User bookstack runs as.";
-      type = types.str;
-    };
+    enable = lib.mkEnableOption "BookStack: A platform to create documentation/wiki content built with PHP & Laravel";
+
+    package =
+      lib.mkPackageOption pkgs "bookstack" { }
+      // lib.mkOption {
+        apply =
+          bookstack:
+          bookstack.override (prev: {
+            dataDir = cfg.dataDir;
+          });
+      };
 
-    group = mkOption {
-      default = "bookstack";
-      description = "Group bookstack runs as.";
-      type = types.str;
+    user = lib.mkOption {
+      default = defaultUser;
+      description = "User bookstack runs as";
+      type = lib.types.str;
     };
 
-    appKeyFile = mkOption {
-      description = ''
-        A file containing the Laravel APP_KEY - a 32 character long,
-        base64 encoded key used for encryption where needed. Can be
-        generated with `head -c 32 /dev/urandom | base64`.
-      '';
-      example = "/run/keys/bookstack-appkey";
-      type = types.path;
+    group = lib.mkOption {
+      default = if (cfg.nginx != null) then config.services.nginx.group else defaultGroup;
+      defaultText = "If `services.bookstack.nginx` has any attributes then `nginx` else ${defaultGroup}";
+      description = "Group bookstack runs as";
+      type = lib.types.str;
     };
 
     hostname = lib.mkOption {
@@ -83,147 +230,127 @@ in
       '';
     };
 
-    appURL = mkOption {
-      description = ''
-        The root URL that you want to host BookStack on. All URLs in BookStack will be generated using this value.
-        If you change this in the future you may need to run a command to update stored URLs in the database. Command example: `php artisan bookstack:update-url https://old.example.com https://new.example.com`
-      '';
-      default = "http${lib.optionalString tlsEnabled "s"}://${cfg.hostname}";
-      defaultText = ''http''${lib.optionalString tlsEnabled "s"}://''${cfg.hostname}'';
-      example = "https://example.com";
-      type = types.str;
-    };
-
-    dataDir = mkOption {
+    dataDir = lib.mkOption {
       description = "BookStack data directory";
       default = "/var/lib/bookstack";
-      type = types.path;
-    };
-
-    database = {
-      host = mkOption {
-        type = types.str;
-        default = "localhost";
-        description = "Database host address.";
-      };
-      port = mkOption {
-        type = types.port;
-        default = 3306;
-        description = "Database host port.";
-      };
-      name = mkOption {
-        type = types.str;
-        default = "bookstack";
-        description = "Database name.";
-      };
-      user = mkOption {
-        type = types.str;
-        default = user;
-        defaultText = literalExpression "user";
-        description = "Database username.";
-      };
-      passwordFile = mkOption {
-        type = with types; nullOr path;
-        default = null;
-        example = "/run/keys/bookstack-dbpassword";
-        description = ''
-          A file containing the password corresponding to
-          {option}`database.user`.
-        '';
-      };
-      createLocally = mkOption {
-        type = types.bool;
-        default = false;
-        description = "Create the database and database user locally.";
-      };
+      type = lib.types.path;
     };
 
-    mail = {
-      driver = mkOption {
-        type = types.enum [
-          "smtp"
-          "sendmail"
-        ];
-        default = "smtp";
-        description = "Mail driver to use.";
-      };
-      host = mkOption {
-        type = types.str;
-        default = "localhost";
-        description = "Mail host address.";
-      };
-      port = mkOption {
-        type = types.port;
-        default = 1025;
-        description = "Mail host port.";
-      };
-      fromName = mkOption {
-        type = types.str;
-        default = "BookStack";
-        description = "Mail \"from\" name.";
-      };
-      from = mkOption {
-        type = types.str;
-        default = "mail@bookstackapp.com";
-        description = "Mail \"from\" email.";
-      };
-      user = mkOption {
-        type = with types; nullOr str;
-        default = null;
-        example = "bookstack";
-        description = "Mail username.";
-      };
-      passwordFile = mkOption {
-        type = with types; nullOr path;
-        default = null;
-        example = "/run/keys/bookstack-mailpassword";
-        description = ''
-          A file containing the password corresponding to
-          {option}`mail.user`.
-        '';
-      };
-      encryption = mkOption {
-        type = with types; nullOr (enum [ "tls" ]);
-        default = null;
-        description = "SMTP encryption mechanism to use.";
+    settings = lib.mkOption {
+      default = { };
+      description = ''
+        Options for Bookstack configuration. Refer to
+        <https://github.com/BookStackApp/BookStack/blob/development/.env.example> for
+        details on supported values. For passing secrets, append "_FILE" to the
+        setting name. For example, you may create a file `/var/secrets/db_pass.txt`
+        and set `services.bookstack.settings.DB_PASSWORD_FILE` to `/var/secrets/db_pass.txt`
+        instead of providing a plaintext password using `services.bookstack.settings.DB_PASSWORD`.
+      '';
+      example = lib.literalExpression ''
+        {
+          APP_ENV = "production";
+          APP_KEY_FILE = "/var/secrets/bookstack-app-key.txt";
+          DB_HOST = "db";
+          DB_PORT = 3306;
+          DB_DATABASE = "bookstack";
+          DB_USERNAME = "bookstack";
+          DB_PASSWORD_FILE = "/var/secrets/bookstack-mysql-password.txt";
+        }
+      '';
+      type = lib.types.submodule {
+        freeformType = lib.types.attrsOf (
+          lib.types.oneOf [
+            lib.types.str
+            lib.types.int
+            lib.types.bool
+          ]
+        );
+        options = {
+          DB_PORT = lib.mkOption {
+            type = lib.types.port;
+            default = 3306;
+            description = ''
+              The port your database is listening at.
+            '';
+          };
+          DB_HOST = lib.mkOption {
+            type = lib.types.str;
+            default = "localhost";
+            description = ''
+              The IP or hostname which hosts your database.
+            '';
+          };
+          DB_PASSWORD_FILE = lib.mkOption {
+            type = lib.types.path;
+            description = ''
+              The file containing your mysql/mariadb database password.
+            '';
+            example = "/var/secrets/bookstack-mysql-pass.txt";
+          };
+          APP_KEY_FILE = lib.mkOption {
+            type = lib.types.path;
+            description = ''
+              The path to your appkey.
+              The file should contain a 32 character random app key.
+              This may be set using `echo "base64:$(head -c 32 /dev/urandom | base64)" > /path/to/key-file`.
+            '';
+          };
+          APP_URL = lib.mkOption {
+            type = lib.types.str;
+            default =
+              if cfg.hostname == "localhost" then "http://${cfg.hostname}" else "https://${cfg.hostname}";
+            defaultText = ''http(s)://''${config.services.bookstack.hostname}'';
+            description = ''
+              The root URL that you want to host BookStack on. All URLs in BookStack
+              will be generated using this value. It is used to validate specific
+              requests and to generate URLs in emails.
+            '';
+            example = "https://example.com";
+          };
+        };
       };
     };
 
-    maxUploadSize = mkOption {
-      type = types.str;
+    maxUploadSize = lib.mkOption {
+      type = lib.types.str;
       default = "18M";
       example = "1G";
       description = "The maximum size for uploads (e.g. images).";
     };
 
-    poolConfig = mkOption {
-      type =
-        with types;
-        attrsOf (oneOf [
-          str
-          int
-          bool
-        ]);
-      default = {
-        "pm" = "dynamic";
-        "pm.max_children" = 32;
-        "pm.start_servers" = 2;
-        "pm.min_spare_servers" = 2;
-        "pm.max_spare_servers" = 4;
-        "pm.max_requests" = 500;
-      };
+    poolConfig = lib.mkOption {
+      type = lib.types.attrsOf (
+        lib.types.oneOf [
+          lib.types.str
+          lib.types.int
+          lib.types.bool
+        ]
+      );
+      default = { };
+      defaultText = ''
+        {
+          "pm" = "dynamic";
+          "pm.max_children" = 32;
+          "pm.start_servers" = 2;
+          "pm.min_spare_servers" = 2;
+          "pm.max_spare_servers" = 4;
+          "pm.max_requests" = 500;
+        }
+      '';
       description = ''
-        Options for the bookstack PHP pool. See the documentation on `php-fpm.conf`
+        Options for the Bookstack PHP pool. See the documentation on `php-fpm.conf`
         for details on configuration directives.
       '';
     };
 
-    nginx = mkOption {
-      type = types.submodule (
-        recursiveUpdate (import ../web-servers/nginx/vhost-options.nix { inherit config lib; }) { }
+    nginx = lib.mkOption {
+      type = lib.types.nullOr (
+        lib.types.submodule (
+          lib.recursiveUpdate (import ../web-servers/nginx/vhost-options.nix { inherit config lib; }) { }
+        )
       );
-      default = { };
-      example = literalExpression ''
+      default = null;
+      example = lib.literalExpression ''
         {
           serverAliases = [
             "bookstack.''${config.networking.domain}"
@@ -237,154 +364,59 @@ in
         With this option, you can customize the nginx virtualHost settings.
       '';
     };
-
-    config = mkOption {
-      type =
-        with types;
-        attrsOf (
-          nullOr (
-            either
-              (oneOf [
-                bool
-                int
-                port
-                path
-                str
-              ])
-              (submodule {
-                options = {
-                  _secret = mkOption {
-                    type = nullOr str;
-                    description = ''
-                      The path to a file containing the value the
-                      option should be set to in the final
-                      configuration file.
-                    '';
-                  };
-                };
-              })
-          )
-        );
-      default = { };
-      example = literalExpression ''
-        {
-          ALLOWED_IFRAME_HOSTS = "https://example.com";
-          WKHTMLTOPDF = "/home/user/bins/wkhtmltopdf";
-          AUTH_METHOD = "oidc";
-          OIDC_NAME = "MyLogin";
-          OIDC_DISPLAY_NAME_CLAIMS = "name";
-          OIDC_CLIENT_ID = "bookstack";
-          OIDC_CLIENT_SECRET = {_secret = "/run/keys/oidc_secret";};
-          OIDC_ISSUER = "https://keycloak.example.com/auth/realms/My%20Realm";
-          OIDC_ISSUER_DISCOVER = true;
-        }
-      '';
-      description = ''
-        BookStack configuration options to set in the
-        {file}`.env` file.
-
-        Refer to <https://www.bookstackapp.com/docs/>
-        for details on supported values.
-
-        Settings containing secret data should be set to an attribute
-        set containing the attribute `_secret` - a
-        string pointing to a file containing the value the option
-        should be set to. See the example to get a better picture of
-        this: in the resulting {file}`.env` file, the
-        `OIDC_CLIENT_SECRET` key will be set to the
-        contents of the {file}`/run/keys/oidc_secret`
-        file.
-      '';
-    };
-
   };
 
-  config = mkIf cfg.enable {
-
-    assertions = [
-      {
-        assertion = db.createLocally -> db.user == user;
-        message = "services.bookstack.database.user must be set to ${user} if services.bookstack.database.createLocally is set true.";
-      }
-      {
-        assertion = db.createLocally -> db.passwordFile == null;
-        message = "services.bookstack.database.passwordFile cannot be specified if services.bookstack.database.createLocally is set to true.";
-      }
-    ];
-
-    services.bookstack.config = {
-      APP_KEY._secret = cfg.appKeyFile;
-      APP_URL = cfg.appURL;
-      DB_HOST = db.host;
-      DB_PORT = db.port;
-      DB_DATABASE = db.name;
-      DB_USERNAME = db.user;
-      MAIL_DRIVER = mail.driver;
-      MAIL_FROM_NAME = mail.fromName;
-      MAIL_FROM = mail.from;
-      MAIL_HOST = mail.host;
-      MAIL_PORT = mail.port;
-      MAIL_USERNAME = mail.user;
-      MAIL_ENCRYPTION = mail.encryption;
-      DB_PASSWORD._secret = db.passwordFile;
-      MAIL_PASSWORD._secret = mail.passwordFile;
-      APP_SERVICES_CACHE = "/run/bookstack/cache/services.php";
-      APP_PACKAGES_CACHE = "/run/bookstack/cache/packages.php";
-      APP_CONFIG_CACHE = "/run/bookstack/cache/config.php";
-      APP_ROUTES_CACHE = "/run/bookstack/cache/routes-v7.php";
-      APP_EVENTS_CACHE = "/run/bookstack/cache/events.php";
-      SESSION_SECURE_COOKIE = tlsEnabled;
-    };
-
-    environment.systemPackages = [ artisan ];
-
-    services.mysql = mkIf db.createLocally {
-      enable = true;
-      package = mkDefault pkgs.mariadb;
-      ensureDatabases = [ db.name ];
-      ensureUsers = [
-        {
-          name = db.user;
-          ensurePermissions = {
-            "${db.name}.*" = "ALL PRIVILEGES";
-          };
-        }
-      ];
-    };
+  config = lib.mkIf cfg.enable {
 
     services.phpfpm.pools.bookstack = {
-      inherit user;
-      inherit group;
+      inherit user group;
+      phpPackage = cfg.package.phpPackage;
       phpOptions = ''
         log_errors = on
         post_max_size = ${cfg.maxUploadSize}
         upload_max_filesize = ${cfg.maxUploadSize}
       '';
       settings = {
-        "listen.mode" = "0660";
-        "listen.owner" = user;
-        "listen.group" = group;
+        "listen.mode" = lib.mkDefault "0660";
+        "listen.owner" = lib.mkDefault user;
+        "listen.group" = lib.mkDefault group;
+        "pm" = lib.mkDefault "dynamic";
+        "pm.max_children" = lib.mkDefault 32;
+        "pm.start_servers" = lib.mkDefault 2;
+        "pm.min_spare_servers" = lib.mkDefault 2;
+        "pm.max_spare_servers" = lib.mkDefault 4;
+        "pm.max_requests" = lib.mkDefault 500;
       } // cfg.poolConfig;
     };
 
-    services.nginx = {
-      enable = mkDefault true;
+    services.nginx = lib.mkIf (cfg.nginx != null) {
+      enable = true;
       recommendedTlsSettings = true;
       recommendedOptimisation = true;
       recommendedGzipSettings = true;
-      virtualHosts.${cfg.hostname} = mkMerge [
+      virtualHosts.${cfg.hostname} = lib.mkMerge [
         cfg.nginx
         {
-          root = mkForce "${bookstack}/public";
           locations = {
             "/" = {
+              root = "${cfg.package}/public";
               index = "index.php";
               tryFiles = "$uri $uri/ /index.php?$query_string";
+              extraConfig = ''
+                sendfile off;
+              '';
+            };
+            "~ \\.php$" = {
+              root = "${cfg.package}/public";
+              extraConfig = ''
+                include ${config.services.nginx.package}/conf/fastcgi_params;
+                fastcgi_param SCRIPT_FILENAME $request_filename;
+                fastcgi_param modHeadersAvailable true; # Avoid sending the security headers twice
+                fastcgi_pass unix:${config.services.phpfpm.pools."bookstack".socket};
+              '';
             };
-            "~ \\.php$".extraConfig = ''
-              fastcgi_pass unix:${config.services.phpfpm.pools."bookstack".socket};
-            '';
             "~ \\.(js|css|gif|png|ico|jpg|jpeg)$" = {
+              root = "${cfg.package}/public";
               extraConfig = "expires 365d;";
             };
           };
@@ -393,78 +425,16 @@ in
     };
 
     systemd.services.bookstack-setup = {
-      description = "Preparation tasks for BookStack";
+      after = [ "mysql.service" ];
+      requiredBy = [ "phpfpm-bookstack.service" ];
       before = [ "phpfpm-bookstack.service" ];
-      after = optional db.createLocally "mysql.service";
-      wantedBy = [ "multi-user.target" ];
       serviceConfig = {
-        Type = "oneshot";
+        ExecStart = bookstack-maintenance;
         RemainAfterExit = true;
-        User = user;
-        WorkingDirectory = "${bookstack}";
-        RuntimeDirectory = "bookstack/cache";
-        RuntimeDirectoryMode = "0700";
-      };
-      path = [ pkgs.replace-secret ];
-      script =
-        let
-          isSecret = v: isAttrs v && v ? _secret && isString v._secret;
-          bookstackEnvVars = lib.generators.toKeyValue {
-            mkKeyValue = lib.flip lib.generators.mkKeyValueDefault "=" {
-              mkValueString =
-                v:
-                with builtins;
-                if isInt v then
-                  toString v
-                else if isString v then
-                  v
-                else if true == v then
-                  "true"
-                else if false == v then
-                  "false"
-                else if isSecret v then
-                  hashString "sha256" v._secret
-                else
-                  throw "unsupported type ${typeOf v}: ${(lib.generators.toPretty { }) v}";
-            };
-          };
-          secretPaths = lib.mapAttrsToList (_: v: v._secret) (lib.filterAttrs (_: isSecret) cfg.config);
-          mkSecretReplacement = file: ''
-            replace-secret ${
-              escapeShellArgs [
-                (builtins.hashString "sha256" file)
-                file
-                "${cfg.dataDir}/.env"
-              ]
-            }
-          '';
-          secretReplacements = lib.concatMapStrings mkSecretReplacement secretPaths;
-          filteredConfig = lib.converge (lib.filterAttrsRecursive (
-            _: v:
-            !elem v [
-              { }
-              null
-            ]
-          )) cfg.config;
-          bookstackEnv = pkgs.writeText "bookstack.env" (bookstackEnvVars filteredConfig);
-        in
-        ''
-          # error handling
-          set -euo pipefail
-
-          # set permissions
-          umask 077
-
-          # create .env file
-          install -T -m 0600 -o ${user} ${bookstackEnv} "${cfg.dataDir}/.env"
-          ${secretReplacements}
-          if ! grep 'APP_KEY=base64:' "${cfg.dataDir}/.env" >/dev/null; then
-              sed -i 's/APP_KEY=/APP_KEY=base64:/' "${cfg.dataDir}/.env"
-          fi
-
-          # migrate db
-          ${pkgs.php}/bin/php artisan migrate --force
-        '';
+      } // commonServiceConfig;
+      unitConfig.JoinsNamespaceOf = "phpfpm-bookstack.service";
+      restartTriggers = [ cfg.package ];
+      partOf = [ "phpfpm-bookstack.service" ];
     };
 
     systemd.tmpfiles.settings."10-bookstack" =
@@ -493,22 +463,25 @@ in
         "${cfg.dataDir}/storage/framework/views".d = defaultConfig;
         "${cfg.dataDir}/storage/logs".d = defaultConfig;
         "${cfg.dataDir}/storage/uploads".d = defaultConfig;
+        "${cfg.dataDir}/cache".d = defaultConfig;
       };
 
     users = {
-      users = mkIf (user == "bookstack") {
+      users = lib.mkIf (user == defaultUser) {
         bookstack = {
           inherit group;
           isSystemUser = true;
+          home = cfg.dataDir;
         };
-        "${config.services.nginx.user}".extraGroups = [ group ];
       };
-      groups = mkIf (group == "bookstack") {
+      groups = lib.mkIf (group == defaultGroup) {
         bookstack = { };
       };
     };
-
   };
 
-  meta.maintainers = with maintainers; [ ymarkus ];
+  meta.maintainers = with lib.maintainers; [
+    ymarkus
+    savyajha
+  ];
 }
