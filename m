From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/mastodon: introduce settings and secrets
Date: Sat, 12 Jul 2025 13:33:23 +0000
Message-ID: <424594.patch.42a9db201fa3@nixpkgs.nixlore.dev>
In-Reply-To: <424594@nixpkgs.nixlore.dev>
References: <424594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424594/commits/42a9db201fa3c77b23081bd4ed72619ba368ab68
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/mastodon.nix  | 276 ++++++++++++------
 .../web-apps/mastodon/remote-databases.nix    |  10 +-
 nixos/tests/web-apps/mastodon/standard.nix    |   4 +-
 3 files changed, 193 insertions(+), 97 deletions(-)

diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
index 88a3ff0faf6b..f74dbf3cc443 100644
--- a/nixos/modules/services/web-apps/mastodon.nix
+++ b/nixos/modules/services/web-apps/mastodon.nix
@@ -10,54 +10,62 @@ let
   cfg = config.services.mastodon;
   opt = options.services.mastodon;
 
+  # This should probably live in pkgs.formats, but pkgs.formats.keyValue doesn't suit our usecase yet.
+  settingToEnvVar =
+    v:
+    if lib.isList v then
+      lib.concatMapStringsSep "," (lib.generators.mkValueStringDefault { }) v
+    else
+      lib.generators.mkValueStringDefault { } v;
+
   # We only want to create a Redis and PostgreSQL databases if we're actually going to connect to it local.
   redisActuallyCreateLocally =
     cfg.redis.createLocally && (cfg.redis.host == "127.0.0.1" || cfg.redis.enableUnixSocket);
   databaseActuallyCreateLocally =
     cfg.database.createLocally && cfg.database.host == "/run/postgresql";
 
-  env = {
-    RAILS_ENV = "production";
-    NODE_ENV = "production";
-
-    BOOTSNAP_CACHE_DIR = "/var/cache/mastodon/precompile";
-    LD_PRELOAD = "${pkgs.jemalloc}/lib/libjemalloc.so";
-
-    # Concurrency mastodon-web
-    WEB_CONCURRENCY = toString cfg.webProcesses;
-    MAX_THREADS = toString cfg.webThreads;
-
-    DB_USER = cfg.database.user;
-
-    DB_HOST = cfg.database.host;
-    DB_NAME = cfg.database.name;
-    LOCAL_DOMAIN = cfg.localDomain;
-    SMTP_SERVER = cfg.smtp.host;
-    SMTP_PORT = toString cfg.smtp.port;
-    SMTP_FROM_ADDRESS = cfg.smtp.fromAddress;
-    PAPERCLIP_ROOT_PATH = "/var/lib/mastodon/public-system";
-    PAPERCLIP_ROOT_URL = "/system";
-    ES_ENABLED = if (cfg.elasticsearch.host != null) then "true" else "false";
-
-    TRUSTED_PROXY_IP = cfg.trustedProxy;
-  }
-  // lib.optionalAttrs (cfg.redis.host != null) { REDIS_HOST = cfg.redis.host; }
-  // lib.optionalAttrs (cfg.redis.port != null) { REDIS_PORT = toString cfg.redis.port; }
-  // lib.optionalAttrs (cfg.redis.createLocally && cfg.redis.enableUnixSocket) {
-    REDIS_URL = "unix://${config.services.redis.servers.mastodon.unixSocket}";
-  }
-  // lib.optionalAttrs (cfg.database.host != "/run/postgresql" && cfg.database.port != null) {
-    DB_PORT = toString cfg.database.port;
-  }
-  // lib.optionalAttrs cfg.smtp.authenticate { SMTP_LOGIN = cfg.smtp.user; }
-  // lib.optionalAttrs (cfg.elasticsearch.host != null) { ES_HOST = cfg.elasticsearch.host; }
-  // lib.optionalAttrs (cfg.elasticsearch.host != null) { ES_PORT = toString cfg.elasticsearch.port; }
-  // lib.optionalAttrs (cfg.elasticsearch.host != null && cfg.elasticsearch.prefix != null) {
-    ES_PREFIX = cfg.elasticsearch.prefix;
-  }
-  // lib.optionalAttrs (cfg.elasticsearch.host != null) { ES_PRESET = cfg.elasticsearch.preset; }
-  // lib.optionalAttrs (cfg.elasticsearch.user != null) { ES_USER = cfg.elasticsearch.user; }
-  // cfg.extraConfig;
+  env =
+    builtins.mapAttrs (_: settingToEnvVar) (lib.filterAttrs (_: v: !isNull v) cfg.settings)
+    // {
+      RAILS_ENV = "production";
+      NODE_ENV = "production";
+
+      BOOTSNAP_CACHE_DIR = "/var/cache/mastodon/precompile";
+      LD_PRELOAD = "${pkgs.jemalloc}/lib/libjemalloc.so";
+
+      # Concurrency mastodon-web
+      WEB_CONCURRENCY = toString cfg.webProcesses;
+      MAX_THREADS = toString cfg.webThreads;
+
+      DB_USER = cfg.database.user;
+
+      DB_HOST = cfg.database.host;
+      DB_NAME = cfg.database.name;
+      SMTP_SERVER = cfg.smtp.host;
+      SMTP_PORT = toString cfg.smtp.port;
+      SMTP_FROM_ADDRESS = cfg.smtp.fromAddress;
+      PAPERCLIP_ROOT_PATH = "/var/lib/mastodon/public-system";
+      PAPERCLIP_ROOT_URL = "/system";
+      ES_ENABLED = if (cfg.elasticsearch.host != null) then "true" else "false";
+
+      TRUSTED_PROXY_IP = cfg.trustedProxy;
+    }
+    // lib.optionalAttrs (cfg.redis.host != null) { REDIS_HOST = cfg.redis.host; }
+    // lib.optionalAttrs (cfg.redis.port != null) { REDIS_PORT = toString cfg.redis.port; }
+    // lib.optionalAttrs (cfg.redis.createLocally && cfg.redis.enableUnixSocket) {
+      REDIS_URL = "unix://${config.services.redis.servers.mastodon.unixSocket}";
+    }
+    // lib.optionalAttrs (cfg.database.host != "/run/postgresql" && cfg.database.port != null) {
+      DB_PORT = toString cfg.database.port;
+    }
+    // lib.optionalAttrs cfg.smtp.authenticate { SMTP_LOGIN = cfg.smtp.user; }
+    // lib.optionalAttrs (cfg.elasticsearch.host != null) { ES_HOST = cfg.elasticsearch.host; }
+    // lib.optionalAttrs (cfg.elasticsearch.host != null) { ES_PORT = toString cfg.elasticsearch.port; }
+    // lib.optionalAttrs (cfg.elasticsearch.host != null && cfg.elasticsearch.prefix != null) {
+      ES_PREFIX = cfg.elasticsearch.prefix;
+    }
+    // lib.optionalAttrs (cfg.elasticsearch.host != null) { ES_PRESET = cfg.elasticsearch.preset; }
+    // lib.optionalAttrs (cfg.elasticsearch.user != null) { ES_USER = cfg.elasticsearch.user; };
 
   systemCallsList = [
     "@cpu-emulation"
@@ -265,6 +273,58 @@ in
       "mastodon"
       "otpSecretFile"
     ] "The OTP_SECRET option was removed from Mastodon in version 4.4.0")
+    (lib.mkRenamedOptionModule
+      [
+        "services"
+        "mastodon"
+        "extraConfig"
+      ]
+      [
+        "services"
+        "mastodon"
+        "settings"
+      ]
+    )
+    (lib.mkRenamedOptionModule
+      [
+        "services"
+        "mastodon"
+        "localDomain"
+      ]
+      [
+        "services"
+        "mastodon"
+        "settings"
+        "LOCAL_DOMAIN"
+      ]
+    )
+    (lib.mkRenamedOptionModule
+      [
+        "services"
+        "mastodon"
+        "secretKeyBaseFile"
+      ]
+      [
+        "services"
+        "mastodon"
+        "secrets"
+        "SECRET_KEY_BASE"
+      ]
+    )
+    (lib.mkRenamedOptionModule
+      [
+        "services"
+        "mastodon"
+        "database"
+        "passwordFile"
+      ]
+      [
+        "services"
+        "mastodon"
+        "secrets"
+        "DB_PASS"
+      ]
+    )
   ];
 
   options = {
@@ -435,12 +495,6 @@ in
         type = lib.types.str;
       };
 
-      localDomain = lib.mkOption {
-        description = "The domain serving your Mastodon instance.";
-        example = "social.example.org";
-        type = lib.types.str;
-      };
-
       activeRecordEncryptionDeterministicKeyFile = lib.mkOption {
         description = ''
           This key must be set to enable the Active Record Encryption feature within
@@ -486,19 +540,6 @@ in
         type = lib.types.str;
       };
 
-      secretKeyBaseFile = lib.mkOption {
-        description = ''
-          Path to file containing the secret key base.
-          A new secret key base can be generated by running:
-
-          `nix build -f '<nixpkgs>' mastodon; cd result; bin/bundle exec rails secret`
-
-          If this file does not exist, it will be created with a new secret key base.
-        '';
-        default = "/var/lib/mastodon/secrets/secret-key-base";
-        type = lib.types.str;
-      };
-
       trustedProxy = lib.mkOption {
         description = ''
           You need to set it to the IP from which your reverse proxy sends requests to Mastodon's web process,
@@ -594,16 +635,6 @@ in
           default = "mastodon";
           description = "Database user.";
         };
-
-        passwordFile = lib.mkOption {
-          type = lib.types.nullOr lib.types.path;
-          default = null;
-          example = "/var/lib/mastodon/secrets/db-password";
-          description = ''
-            A file containing the password corresponding to
-            {option}`database.user`.
-          '';
-        };
       };
 
       smtp = {
@@ -711,14 +742,6 @@ in
 
       package = lib.mkPackageOption pkgs "mastodon" { };
 
-      extraConfig = lib.mkOption {
-        type = lib.types.attrs;
-        default = { };
-        description = ''
-          Extra environment variables to pass to all mastodon services.
-        '';
-      };
-
       extraEnvFiles = lib.mkOption {
         type = with lib.types; listOf path;
         default = [ ];
@@ -768,6 +791,72 @@ in
           '';
         };
       };
+
+      settings = lib.mkOption {
+        description = ''
+          Environment variable passed to Mastodon.
+          See <https://docs.joinmastodon.org/admin/config/> for documentation.
+        '';
+        default = { };
+        type = lib.types.submodule {
+          freeformType =
+            with lib.types;
+            let
+              atom = oneOf [
+                bool
+                int
+                float
+                str
+              ];
+            in
+            attrsOf (
+              nullOr (oneOf [
+                atom
+                (listOf atom)
+              ])
+            );
+          options = {
+            LOCAL_DOMAIN = lib.mkOption {
+              description = "The domain serving your Mastodon instance.";
+              example = "social.example.org";
+              type = lib.types.str;
+            };
+          };
+        };
+      };
+      secrets = lib.mkOption {
+        description = ''
+          Similar to `services.mastodon.settings` but for secret values that are therefore exposed as file paths with the individual secret value inside.
+        '';
+        default = { };
+        type = lib.types.submodule {
+          freeformType = lib.types.attrsOf (lib.types.nullOr lib.types.path);
+          options = {
+            SECRET_KEY_BASE = lib.mkOption {
+              description = ''
+                Path to file containing the secret key base.
+                A new secret key base can be generated by running:
+
+                `nix build -f '<nixpkgs>' mastodon; cd result; bin/bundle exec rails secret`
+
+                If this file does not exist, it will be created with a new secret key base.
+              '';
+              default = "/var/lib/mastodon/secrets/secret-key-base";
+              type = lib.types.path;
+            };
+            DB_PASS = lib.mkOption {
+              type = lib.types.nullOr lib.types.path;
+              default = null;
+              example = "/var/lib/mastodon/secrets/db-password";
+              description = ''
+                A file containing the password corresponding to
+                {option}`database.user`.
+              '';
+            };
+          };
+        };
+      };
+
     };
   };
 
@@ -846,7 +935,14 @@ in
               -> lib.versionAtLeast config.services.postgresql.finalPackage.version "14";
             message = "Mastodon requires at least PostgreSQL 14.";
           }
-        ];
+        ]
+        ++ (map (secret: {
+          assertion = !cfg.settings ? secret;
+          message = ''
+            ${secret} can't be defined in `services.mastodon.settings` as it is a secret.
+            Store it in a file and provide it via `services.mastodon.secrets.${secret}` instead.
+          '';
+        }) (builtins.attrNames cfg.secrets));
 
         environment.systemPackages = [ mastodonTootctl ];
 
@@ -867,6 +963,7 @@ in
 
         systemd.services.mastodon-init-dirs = {
           script = ''
+            set -eou pipefail
             umask 077
 
             if ! test -d /var/cache/mastodon/precompile; then
@@ -884,9 +981,9 @@ in
               mkdir -p $(dirname ${cfg.activeRecordEncryptionPrimaryKeyFile})
               bin/rails db:encryption:init | grep --only-matching "ACTIVE_RECORD_ENCRYPTION_PRIMARY_KEY=[^ ]\+" | sed 's/^ACTIVE_RECORD_ENCRYPTION_PRIMARY_KEY=//' > ${cfg.activeRecordEncryptionPrimaryKeyFile}
             fi
-            if ! test -f ${cfg.secretKeyBaseFile}; then
-              mkdir -p $(dirname ${cfg.secretKeyBaseFile})
-              bin/bundle exec rails secret > ${cfg.secretKeyBaseFile}
+            if ! test -f ${cfg.secrets.SECRET_KEY_BASE}; then
+              mkdir -p $(dirname ${cfg.secrets.SECRET_KEY_BASE})
+              bin/bundle exec rails secret > ${cfg.secrets.SECRET_KEY_BASE}
             fi
             if ! test -f ${cfg.vapidPrivateKeyFile}; then
               mkdir -p $(dirname ${cfg.vapidPrivateKeyFile}) $(dirname ${cfg.vapidPublicKeyFile})
@@ -899,16 +996,15 @@ in
             ACTIVE_RECORD_ENCRYPTION_DETERMINISTIC_KEY="$(cat ${cfg.activeRecordEncryptionDeterministicKeyFile})"
             ACTIVE_RECORD_ENCRYPTION_KEY_DERIVATION_SALT="$(cat ${cfg.activeRecordEncryptionKeyDerivationSaltFile})"
             ACTIVE_RECORD_ENCRYPTION_PRIMARY_KEY="$(cat ${cfg.activeRecordEncryptionPrimaryKeyFile})"
-            SECRET_KEY_BASE="$(cat ${cfg.secretKeyBaseFile})"
             VAPID_PRIVATE_KEY="$(cat ${cfg.vapidPrivateKeyFile})"
             VAPID_PUBLIC_KEY="$(cat ${cfg.vapidPublicKeyFile})"
           ''
+          + (lib.concatMapAttrsStringSep "" (name: path: ''
+            ${name}="$(cat '${path}')"
+          '') (lib.filterAttrs (_: v: !isNull v) cfg.secrets))
           + lib.optionalString (cfg.redis.passwordFile != null) ''
             REDIS_PASSWORD="$(cat ${cfg.redis.passwordFile})"
           ''
-          + lib.optionalString (cfg.database.passwordFile != null) ''
-            DB_PASS="$(cat ${cfg.database.passwordFile})"
-          ''
           + lib.optionalString cfg.smtp.authenticate ''
             SMTP_PASSWORD="$(cat ${cfg.smtp.passwordFile})"
           ''
@@ -939,7 +1035,7 @@ in
           script =
             lib.optionalString (!databaseActuallyCreateLocally) ''
               umask 077
-              export PGPASSWORD="$(cat '${cfg.database.passwordFile}')"
+              export PGPASSWORD="$(cat '${cfg.secrets.DB_PASS}')"
             ''
             + ''
               result="$(psql -t --csv -c \
@@ -1062,7 +1158,7 @@ in
         services.nginx = lib.mkIf cfg.configureNginx {
           enable = true;
           recommendedProxySettings = true; # required for redirections to work
-          virtualHosts."${cfg.localDomain}" = {
+          virtualHosts."${cfg.settings.LOCAL_DOMAIN}" = {
             root = "${cfg.package}/public/";
             # mastodon only supports https, but you can override this if you offload tls elsewhere.
             forceSSL = lib.mkDefault true;
@@ -1104,7 +1200,7 @@ in
 
         services.postfix = lib.mkIf (cfg.smtp.createLocally && cfg.smtp.host == "127.0.0.1") {
           enable = true;
-          settings.main.myhostname = lib.mkDefault "${cfg.localDomain}";
+          settings.main.myhostname = lib.mkDefault "${cfg.settings.LOCAL_DOMAIN}";
         };
 
         services.redis.servers.mastodon = lib.mkIf redisActuallyCreateLocally (
diff --git a/nixos/tests/web-apps/mastodon/remote-databases.nix b/nixos/tests/web-apps/mastodon/remote-databases.nix
index 8b49a908de42..0ffe561c6cd8 100644
--- a/nixos/tests/web-apps/mastodon/remote-databases.nix
+++ b/nixos/tests/web-apps/mastodon/remote-databases.nix
@@ -126,7 +126,7 @@ import ../../make-test-python.nix (
           environment = {
             etc = {
               "mastodon/password-redis-db".text = redisPassword;
-              "mastodon/password-posgressql-db".text = postgresqlPassword;
+              "mastodon/password-postgresql-db".text = postgresqlPassword;
             };
           };
 
@@ -149,7 +149,6 @@ import ../../make-test-python.nix (
           services.mastodon = {
             enable = true;
             configureNginx = false;
-            localDomain = "mastodon.local";
             enableUnixSocket = false;
             streamingProcesses = 2;
             redis = {
@@ -164,18 +163,19 @@ import ../../make-test-python.nix (
               port = 5432;
               name = "mastodon";
               user = "mastodon";
-              passwordFile = "/etc/mastodon/password-posgressql-db";
             };
             smtp = {
               createLocally = false;
               fromAddress = "mastodon@mastodon.local";
             };
-            extraConfig = {
+            trustedProxy = "192.168.2.103";
+            settings = {
+              LOCAL_DOMAIN = "mastodon.local";
               BIND = "0.0.0.0";
               EMAIL_DOMAIN_ALLOWLIST = "example.com";
               RAILS_SERVE_STATIC_FILES = "true";
-              TRUSTED_PROXY_IP = "192.168.2.103";
             };
+            secrets.DB_PASS = "/etc/mastodon/password-postgresql-db";
           };
         };
 
diff --git a/nixos/tests/web-apps/mastodon/standard.nix b/nixos/tests/web-apps/mastodon/standard.nix
index d4769d4b39ec..a8cb778d32e1 100644
--- a/nixos/tests/web-apps/mastodon/standard.nix
+++ b/nixos/tests/web-apps/mastodon/standard.nix
@@ -52,14 +52,14 @@ import ../../make-test-python.nix (
           services.mastodon = {
             enable = true;
             configureNginx = true;
-            localDomain = "mastodon.local";
             enableUnixSocket = false;
             streamingProcesses = 2;
             smtp = {
               createLocally = false;
               fromAddress = "mastodon@mastodon.local";
             };
-            extraConfig = {
+            settings = {
+              LOCAL_DOMAIN = "mastodon.local";
               EMAIL_DOMAIN_ALLOWLIST = "example.com";
             };
           };
