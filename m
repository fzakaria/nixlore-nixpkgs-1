From: "0x57e11a" <stella@lifeless.space>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] nixos/stalwart: refactor to support 0.16/1.0
Date: Thu, 19 Nov 2026 12:04:37 +0000
Message-ID: <590402.patch.4911d7cb3ad4@nixpkgs.nixlore.dev>
In-Reply-To: <590402@nixpkgs.nixlore.dev>
References: <590402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590402/commits/4911d7cb3ad4d115944b7276c23d896ed0d778d5
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Stalwart 0.16/1.0+ have their basic settings configured with a JSON file, instead of a TOML file like 0.15 does.
---
 .../manual/release-notes/rl-2611.section.md   |   2 +
 nixos/modules/services/mail/stalwart.nix      | 335 ++++++++++++------
 2 files changed, 238 insertions(+), 99 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index d85eb4a4746a..e67d9b93e9c1 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -754,6 +754,8 @@ The above example can be migrated via the following structured code block:
 
 - `security.run0.enableSudoAlias` now uses the `run0-sudo-shim` instead of a shell-script to improve compatibility.
 
+- `services.stalwart` now supports versions 0.16+ and 1.0+, including database configuration, admin credentials, etc.
+
 - With `system.etc.overlay.mutable = false`, NixOS now ships an empty `/etc/machine-id` in the image. Previously the file was absent and systemd logged `System cannot boot: Missing /etc/machine-id and /etc/ is read-only` while `ConditionFirstBoot` fired on every boot. With this change, systemd now overlays a transient ID from `/run/machine-id` for the session, and `systemd-machine-id-commit.service` has `ConditionFirstBoot` so it writes the machine-id through to a persistent backing file when one is bind-mounted over `/etc/machine-id`. To persist the machine-id across reboots, bind-mount a writable file containing `uninitialized` over `/etc/machine-id` from the initrd, or set `systemd.machine_id=` on the kernel command line (use `systemd.machine_id=firmware` to derive a stable ID on hardware that supports it).
 
 - `security.run0.persistentAuth` options have been added to support persistent session authentication. The timeout is configurable via `security.polkit.settings.Polkitd.ExpirationSeconds`.
diff --git a/nixos/modules/services/mail/stalwart.nix b/nixos/modules/services/mail/stalwart.nix
index f8696e8fc3eb..0cc7bc2adbf8 100644
--- a/nixos/modules/services/mail/stalwart.nix
+++ b/nixos/modules/services/mail/stalwart.nix
@@ -6,22 +6,16 @@
 }:
 let
   cfg = config.services.stalwart;
-  configFormat = pkgs.formats.toml { };
-  configFile = configFormat.generate "stalwart.toml" cfg.settings;
+
+  since0_16 = lib.versionAtLeast cfg.package.version "0.16";
+  configFormatName = if since0_16 then "json" else "toml";
+  configFormat = pkgs.formats.${configFormatName} { };
+  configFile = configFormat.generate "stalwart.${configFormatName}" cfg.settings;
   useLegacyStorage = lib.versionOlder cfg.stateVersion "24.11";
   pre2605 = lib.versionOlder cfg.stateVersion "26.05";
   stalwartIdentifier = if pre2605 then "stalwart-mail" else "stalwart";
   stalwartIdentifierText = ''if lib.versionOlder config.services.stalwart.stateVersion "26.05" then "stalwart-mail" else "stalwart"'';
 
-  parsePorts =
-    listeners:
-    let
-      parseAddresses = listeners: lib.flatten (lib.mapAttrsToList (name: value: value.bind) listeners);
-      splitAddress = addr: lib.splitString ":" addr;
-      extractPort = addr: lib.toInt (builtins.foldl' (a: b: b) "" (splitAddress addr));
-    in
-    map (address: extractPort address) (parseAddresses listeners);
-
 in
 {
   imports = [
@@ -47,13 +41,17 @@ in
       type = lib.types.bool;
       default = false;
       description = ''
-        Whether to open TCP firewall ports, which are specified in
-        {option}`services.stalwart.settings.server.listener` on all interfaces.
+        Whether to open TCP firewall ports on all interfaces, which are specified in:
+        - {option}`services.stalwart.settings.server.listener` in v0.15
+        - {option}`services.stalwart.recovery.port` in v0.16+ if {option}`services.stalwart.recovery.enable`
+        - {option}`services.stalwart.provision.objects.NetworkListener.objects` in v0.16+ if {option}`services.stalwart.provision.enable`
       '';
     };
 
     settings = lib.mkOption {
-      inherit (configFormat) type;
+      # previously this was `inherit (configFormat) type;`, however now the config format is dependent on the package version,
+      # choosing toml <0.16 and json >=0.16. thankfully, the `type` of the `json` format is identical to `toml` except the base value type is nullable
+      type = (pkgs.formats.json { }).type;
       default = { };
       description = ''
         Configuration options for the Stalwart server.
@@ -90,17 +88,102 @@ in
       '';
     };
 
+    url = lib.mkOption {
+      type = lib.types.str;
+      description = ''
+        The public URL of the instance.
+      '';
+    };
+
+    recovery = {
+      enable = lib.mkOption {
+        type = lib.types.bool;
+        default = false;
+        description = ''
+          Whether to run in recovery mode, serving the web UI on `services.stalwart.recovery.port`.
+
+          See the Stalwart documentation section "[Recovery mode](https://stalw.art/docs/configuration/recovery-mode/)"
+          for details.
+        '';
+      };
+      port = lib.mkOption {
+        type = lib.types.port;
+        default = 8080;
+        description = ''
+          The port to serve the web UI on in bootstrap/recovery mode.
+        '';
+      };
+      logLevel = lib.mkOption {
+        type = lib.types.enum [
+          "error"
+          "warn"
+          "info"
+          "debug"
+          "trace"
+        ];
+        default = "info";
+        description = ''
+          The log level to be used in recovery mode.
+
+          See the Stalwart documentation on "[TracingLevel](https://stalw.art/docs/ref/object/log/#tracinglevel)" for details.
+        '';
+      };
+    };
+
+    admin = {
+      enable = lib.mkOption {
+        type = lib.types.bool;
+        default = false;
+        description = ''
+          Whether to enable the fallback administrator.
+
+          This user is available in both recovery and production modes.
+        '';
+      };
+      username = lib.mkOption {
+        type = lib.types.str;
+        description = ''
+          The username of the fallback administrator used with {option}`admin.enable`.
+
+          For providing the user's password, a credential with an identifier matching the value of {option}`admin.username`
+          is required.
+
+          For it to be automatically used, it can be provided through one of systemd's lookup locations for systemd-credentials,
+          e.g. by creating the file `/run/credstore/fallback_admin`, containing the user's plain-text password.
+          See {manpage}`systemd.exec(5)` (section "CREDENTIALS") and {option}`credentials` for details.
+          Alternatively, configure the corresponding credential with a custom source path explicitly via {option}`credentials`
+          and ensure its key matches {option}`username`.
+        '';
+        example = "fallback_admin";
+      };
+    };
+
+    environmentFile = lib.mkOption {
+      description = ''
+        Path to a file containing extra Stalwart environment variables in the systemd `EnvironmentFile` format.
+        Refer to the [documentation](https://stalw.art/docs/configuration/environment-variables/) for config options.
+
+        This can be used to pass basic config data to Stalwart without putting them in the Nix store.
+      '';
+      type = lib.types.nullOr lib.types.path;
+      default = null;
+      example = "/run/temporary-troubleshooting/stalwart-env";
+    };
+
     credentials = lib.mkOption {
       description = ''
-        Credentials envs used to configure Stalwart secrets.
+        Systemd credentials used to configure Stalwart secrets.
+
         These secrets can be accessed in configuration values with
-        the macros such as
-        `%{file:/run/credentials/stalwart.service/VAR_NAME}%`.
+        macros such as `%{file:/run/credentials/stalwart.service/VAR_NAME}%` on 0.15.x,
+        or `filePath` in `"@type" = "File"` secrets on 0.16+.
+
+        See {manpage}`systemd.exec(5)` (section "CREDENTIALS") for details.
       '';
       type = lib.types.attrsOf lib.types.path;
       default = { };
       example = {
-        user_admin_password = "/run/keys/stalwart_admin_password";
+        fallback_admin = "/run/credstore/stalwart.fallback_admin_password";
       };
     };
 
@@ -108,9 +191,18 @@ in
 
   config = lib.mkIf cfg.enable {
     assertions = [
+      {
+        assertion = cfg.recovery.enable -> since0_16;
+        message = "<option>services.stalwart.recovery.enable</option> requires <option>services.stalwart.package</option> to be at least version 0.16";
+      }
+      {
+        assertion = cfg.admin.enable -> since0_16;
+        message = "<option>services.stalwart.admin.enable</option> requires <option>services.stalwart.package</option> to be at least version 0.16";
+      }
       {
         assertion =
-          !(
+          since0_16
+          || !(
             (lib.hasAttrByPath [ "settings" "queue" ] cfg)
             && (builtins.any (lib.hasAttrByPath [
               "value"
@@ -126,64 +218,71 @@ in
     ];
 
     # Default config: all local
-    services.stalwart.settings = {
-      tracer =
-        if pre2605 then
-          {
-            stdout = {
-              type = lib.mkDefault "stdout";
-              level = lib.mkDefault "info";
-              ansi = lib.mkDefault false; # no colour markers to journald
-              enable = lib.mkDefault true;
-            };
-          }
-        else
-          {
-            journal = {
-              type = lib.mkDefault "journal";
-              level = lib.mkDefault "info";
-              enable = lib.mkDefault true;
-            };
-          };
-      store =
-        if useLegacyStorage then
-          {
-            # structured data in SQLite, blobs on filesystem
-            db.type = lib.mkDefault "sqlite";
-            db.path = lib.mkDefault "${cfg.dataDir}/data/index.sqlite3";
-            fs.type = lib.mkDefault "fs";
-            fs.path = lib.mkDefault "${cfg.dataDir}/data/blobs";
-          }
-        else
-          {
-            # everything in RocksDB
-            db.type = lib.mkDefault "rocksdb";
-            db.path = lib.mkDefault "${cfg.dataDir}/db";
-            db.compression = lib.mkDefault "lz4";
-          };
-      storage.data = lib.mkDefault "db";
-      storage.fts = lib.mkDefault "db";
-      storage.lookup = lib.mkDefault "db";
-      storage.blob = lib.mkDefault (if useLegacyStorage then "fs" else "db");
-      directory.internal.type = lib.mkDefault "internal";
-      directory.internal.store = lib.mkDefault "db";
-      storage.directory = lib.mkDefault "internal";
-      resolver.type = lib.mkDefault "system";
-      resolver.public-suffix = lib.mkDefault [
-        "file://${pkgs.publicsuffix-list}/share/publicsuffix/public_suffix_list.dat"
-      ];
-      spam-filter.resource = lib.mkDefault "file://${cfg.package.spam-filter}/spam-filter.toml";
-      webadmin =
-        let
-          hasHttpListener = builtins.any (listener: listener.protocol == "http") (
-            lib.attrValues (cfg.settings.server.listener or { })
-          );
-        in
+    services.stalwart.settings =
+      if since0_16 then
+        {
+          "@type" = lib.mkDefault "RocksDb";
+          path = lib.mkDefault "${cfg.dataDir}/db";
+        }
+      else
         {
-          path = "/var/cache/${stalwartIdentifier}";
-          resource = lib.mkIf hasHttpListener (lib.mkDefault "file://${cfg.package.webadmin}/webadmin.zip");
+          tracer =
+            if pre2605 then
+              {
+                stdout = {
+                  type = lib.mkDefault "stdout";
+                  level = lib.mkDefault "info";
+                  ansi = lib.mkDefault false; # no colour markers to journald
+                  enable = lib.mkDefault true;
+                };
+              }
+            else
+              {
+                journal = {
+                  type = lib.mkDefault "journal";
+                  level = lib.mkDefault "info";
+                  enable = lib.mkDefault true;
+                };
+              };
+          store =
+            if useLegacyStorage then
+              {
+                # structured data in SQLite, blobs on filesystem
+                db.type = lib.mkDefault "sqlite";
+                db.path = lib.mkDefault "${cfg.dataDir}/data/index.sqlite3";
+                fs.type = lib.mkDefault "fs";
+                fs.path = lib.mkDefault "${cfg.dataDir}/data/blobs";
+              }
+            else
+              {
+                # everything in RocksDB
+                db.type = lib.mkDefault "rocksdb";
+                db.path = lib.mkDefault "${cfg.dataDir}/db";
+                db.compression = lib.mkDefault "lz4";
+              };
+          storage.data = lib.mkDefault "db";
+          storage.fts = lib.mkDefault "db";
+          storage.lookup = lib.mkDefault "db";
+          storage.blob = lib.mkDefault (if useLegacyStorage then "fs" else "db");
+          directory.internal.type = lib.mkDefault "internal";
+          directory.internal.store = lib.mkDefault "db";
+          storage.directory = lib.mkDefault "internal";
+          resolver.type = lib.mkDefault "system";
+          resolver.public-suffix = lib.mkDefault [
+            "file://${pkgs.publicsuffix-list}/share/publicsuffix/public_suffix_list.dat"
+          ];
+          spam-filter.resource = lib.mkDefault "file://${cfg.package.spam-filter}/spam-filter.toml";
+          webadmin =
+            let
+              hasHttpListener = builtins.any (listener: listener.protocol == "http") (
+                lib.attrValues (cfg.settings.server.listener or { })
+              );
+            in
+            {
+              path = "/var/cache/${stalwartIdentifier}";
+              resource = lib.mkIf hasHttpListener (lib.mkDefault "file://${cfg.package.webadmin}/webadmin.zip");
+            };
         };
-    };
 
     # This service stores a potentially large amount of data.
     # Running it as a dynamic user would force chown to be run everytime the
@@ -201,9 +300,12 @@ in
       };
     };
 
-    systemd.tmpfiles.rules = [
-      "d '${cfg.dataDir}' - '${cfg.user}' '${cfg.group}' - -"
-    ];
+    systemd.tmpfiles.settings."10-stalwart" = {
+      ${cfg.dataDir + (if useLegacyStorage then "/data/blobs" else "/db")}.d = {
+        user = cfg.user;
+        group = cfg.group;
+      };
+    };
 
     systemd = {
       services.stalwart = {
@@ -214,9 +316,10 @@ in
           "network.target"
         ];
 
+        # Upstream service config
         serviceConfig = {
-          # Upstream service config
-          Type = "simple";
+          # 0.16.26 added sd-notify support, and we can make the service expect notifications
+          Type = if lib.versionAtLeast cfg.package.version "0.16.26" then "notify" else "simple";
           LimitNOFILE = 65536;
           KillMode = "process";
           KillSignal = "SIGINT";
@@ -224,20 +327,31 @@ in
           RestartSec = 5;
           SyslogIdentifier = stalwartIdentifier;
 
-          ExecStartPre =
-            if useLegacyStorage then
-              ''
-                ${lib.getExe' pkgs.coreutils "mkdir"} -p ${cfg.dataDir}/data/blobs
-              ''
+          ExecStart =
+            let
+              env = lib.optionalString cfg.admin.enable "STALWART_RECOVERY_ADMIN=${lib.escapeShellArg cfg.admin.username}:`systemd-creds cat ${lib.escapeShellArg cfg.admin.username}`";
+              cmd = "${lib.getExe cfg.package} --config=${configFile}";
+            in
+            if since0_16 && cfg.admin.enable then
+              "${lib.getExe pkgs.bash} -c ${lib.escapeShellArg "${env} ${cmd}"}"
             else
-              ''
-                ${lib.getExe' pkgs.coreutils "mkdir"} -p ${cfg.dataDir}/db
-              '';
-          ExecStart = [
-            ""
-            "${lib.getExe cfg.package} --config=${configFile}"
-          ];
-          LoadCredential = lib.mapAttrsToList (key: value: "${key}:${value}") cfg.credentials;
+              cmd;
+          Environment =
+            lib.optionals since0_16 [
+              "STALWART_PUBLIC_URL=${cfg.url}"
+            ]
+            ++ lib.optionals cfg.recovery.enable [
+              "STALWART_RECOVERY_MODE=${toString cfg.recovery.enable}"
+              "STALWART_RECOVERY_MODE_PORT=${toString cfg.recovery.port}"
+              "STALWART_RECOVERY_MODE_LOG_LEVEL=${cfg.recovery.logLevel}"
+            ];
+          EnvironmentFile = lib.optional (cfg.environmentFile != null) cfg.environmentFile;
+          LoadCredential =
+            let
+              # default credentials for the admin user, might be overridden by an explicitly configured cred in cfg.credentials
+              adminCreds = lib.optionalAttrs cfg.admin.enable { "${cfg.admin.username}" = cfg.admin.username; };
+            in
+            lib.mapAttrsToList (key: value: "${key}:${value}") (adminCreds // cfg.credentials);
 
           ReadWritePaths = [
             cfg.dataDir
@@ -292,13 +406,35 @@ in
     };
 
     # Make admin commands available in the shell
-    environment.systemPackages = [ cfg.package ];
+    environment.systemPackages = [ cfg.package ] ++ (lib.optional since0_16 pkgs.stalwart-cli);
 
-    networking.firewall =
-      lib.mkIf (cfg.openFirewall && (builtins.hasAttr "listener" cfg.settings.server))
-        {
-          allowedTCPPorts = parsePorts cfg.settings.server.listener;
-        };
+    networking.firewall = lib.mkIf cfg.openFirewall {
+      allowedTCPPorts =
+        let
+          parsePorts =
+            listeners:
+            let
+              parseAddresses = listeners: lib.flatten (lib.mapAttrsToList (name: value: value.bind) listeners);
+              splitAddress = addr: lib.splitString ":" addr;
+              extractPort = addr: lib.toInt (builtins.foldl' (a: b: b) "" (splitAddress addr));
+            in
+            map (address: extractPort address) (parseAddresses listeners);
+        in
+        if since0_16 then
+          if cfg.recovery.enable then
+            [ cfg.recovery.port ]
+          else if cfg.provision.enable then
+            parsePorts (cfg.provision.objects.NetworkListener.objects or [ ])
+          else
+            builtins.warn ''
+              <option>services.stalwart.openFirewall</option> is true, but Stalwart is neither:
+              - in recovery mode <option>services.stalwart.recovery.enable</option>.
+              - being provisioned by <option>services.stalwart.provision.enable</option>.
+              Ports cannot be automatically detected, so none will be opened.
+            '' [ ]
+        else
+          parsePorts (cfg.settings.server.listener or [ ]);
+    };
   };
 
   meta = {
@@ -306,6 +442,7 @@ in
       happysalada
       onny
       norpol
+      hexstella
     ];
   };
 }
