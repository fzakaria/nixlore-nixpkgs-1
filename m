From: "Rutherther" <rutherther@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mautrix-telegram: hardening flags, package option, dataDir option
Date: Wed, 06 Mar 2024 18:59:29 +0000
Message-ID: <293830.patch.2289d71789e5@nixpkgs.nixlore.dev>
In-Reply-To: <293830@nixpkgs.nixlore.dev>
References: <293830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293830/commits/2289d71789e53ec7e6c644ebf26316d5b861cc65
X-GitHub-Login: Rutherther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/matrix/mautrix-telegram.nix      | 107 +++++++++++++++---
 1 file changed, 89 insertions(+), 18 deletions(-)

diff --git a/nixos/modules/services/matrix/mautrix-telegram.nix b/nixos/modules/services/matrix/mautrix-telegram.nix
index 168c8bf436ac..f7204bd7f98f 100644
--- a/nixos/modules/services/matrix/mautrix-telegram.nix
+++ b/nixos/modules/services/matrix/mautrix-telegram.nix
@@ -3,9 +3,11 @@
 with lib;
 
 let
-  dataDir = "/var/lib/mautrix-telegram";
-  registrationFile = "${dataDir}/telegram-registration.yaml";
   cfg = config.services.mautrix-telegram;
+  fullDataDir = "/var/lib/${cfg.dataDir}";
+  relativeDataDir = cfg.dataDir;
+  pkg = cfg.package;
+  registrationFile = "${fullDataDir}/telegram-registration.yaml";
   settingsFormat = pkgs.formats.json {};
   settingsFile =
     settingsFormat.generate "mautrix-telegram-config.json" cfg.settings;
@@ -15,6 +17,17 @@ in {
     services.mautrix-telegram = {
       enable = mkEnableOption (lib.mdDoc "Mautrix-Telegram, a Matrix-Telegram hybrid puppeting/relaybot bridge");
 
+      package = mkPackageOption pkgs "mautrix-telegram" {};
+
+      dataDir = mkOption {
+        type = types.string;
+        default =  "mautrix-telegram";
+        description = mdDoc ''
+          Path to the directory with database, registration, and other data for the bridge service.
+          This path is relative to `/var/lib`, it cannot start with `../` (it cannot be outside of `/var/lib`).
+        '';
+      };
+
       settings = mkOption rec {
         apply = recursiveUpdate default;
         inherit (settingsFormat) type;
@@ -24,11 +37,11 @@ in {
           };
 
           appservice = rec {
-            database = "sqlite:///${dataDir}/mautrix-telegram.db";
+            database = "sqlite:///${fullDataDir}/mautrix-telegram.db";
             database_opts = {};
             hostname = "0.0.0.0";
             port = 8080;
-            address = "http://localhost:${toString port}";
+            address = "http://localhost:${toString cfg.settings.appservice.port}";
           };
 
           bridge = {
@@ -64,6 +77,52 @@ in {
             };
           };
         };
+        defaultText = options.literalExpression ''
+          homeserver = {
+            software = "standard";
+          };
+
+          appservice = rec {
+            database = "sqlite:///var/lib/''${config.services.mautrix-telegram.dataDir}/mautrix-telegram.db";
+            database_opts = {};
+            hostname = "0.0.0.0";
+            port = 8080;
+            address = "http://localhost:''${toString config.service.mautrix-telegram.settings.appservice.port}";
+          };
+
+          bridge = {
+            permissions."*" = "relaybot";
+            relaybot.whitelist = [ ];
+            double_puppet_server_map = {};
+            login_shared_secret_map = {};
+          };
+
+          logging = {
+            version = 1;
+
+            formatters.precise.format = "[%(levelname)s@%(name)s] %(message)s";
+
+            handlers.console = {
+              class = "logging.StreamHandler";
+              formatter = "precise";
+            };
+
+            loggers = {
+              mau.level = "INFO";
+              telethon.level = "INFO";
+
+              # prevent tokens from leaking in the logs:
+              # https://github.com/tulir/mautrix-telegram/issues/351
+              aiohttp.level = "WARNING";
+            };
+
+            # log to console/systemd instead of file
+            root = {
+              level = "INFO";
+              handlers = [ "console" ];
+            };
+          };
+        '';
         example = literalExpression ''
           {
             homeserver = {
@@ -134,6 +193,7 @@ in {
   };
 
   config = mkIf cfg.enable {
+
     systemd.services.mautrix-telegram = {
       description = "Mautrix-Telegram, a Matrix-Telegram hybrid puppeting/relaybot bridge.";
 
@@ -152,40 +212,51 @@ in {
       #  File "python3.10/pathlib.py", line 1440, in expanduser
       #    raise RuntimeError("Could not determine home directory.")
       # RuntimeError: Could not determine home directory.
-      environment.HOME = dataDir;
+      environment.HOME = fullDataDir;
 
       preStart = ''
         # generate the appservice's registration file if absent
         if [ ! -f '${registrationFile}' ]; then
-          ${pkgs.mautrix-telegram}/bin/mautrix-telegram \
+          ${pkg}/bin/mautrix-telegram \
             --generate-registration \
             --config='${settingsFile}' \
             --registration='${registrationFile}'
         fi
-      '' + lib.optionalString (pkgs.mautrix-telegram ? alembic) ''
-        # run automatic database init and migration scripts
-        ${pkgs.mautrix-telegram.alembic}/bin/alembic -x config='${settingsFile}' upgrade head
       '';
 
       serviceConfig = {
         Type = "simple";
-        Restart = "always";
 
-        ProtectSystem = "strict";
+        LockPersonality = true;
+        MemoryDenyWriteExecute = true;
+        NoNewPrivileges = true;
+        PrivateDevices = true;
+        PrivateTmp = true;
+        ProtectClock = true;
+        ProtectControlGroups = true;
         ProtectHome = true;
-        ProtectKernelTunables = true;
+        ProtectHostname = true;
+        ProtectKernelLogs = true;
         ProtectKernelModules = true;
-        ProtectControlGroups = true;
+        ProtectKernelTunables = true;
+        ProtectSystem = "strict";
+        Restart = "on-failure";
+        RestartSec = "30s";
+        RestrictRealtime = true;
+        RestrictSUIDSGID = true;
+        SystemCallArchitectures = "native";
+        SystemCallErrorNumber = "EPERM";
+        SystemCallFilter = ["@system-service"];
+        UMask = 0027;
 
         DynamicUser = true;
-        PrivateTmp = true;
-        WorkingDirectory = pkgs.mautrix-telegram; # necessary for the database migration scripts to be found
-        StateDirectory = baseNameOf dataDir;
-        UMask = "0027";
+        WorkingDirectory = pkg; # necessary for the database migration scripts to be found
+        ReadWritePaths = fullDataDir;
+        StateDirectory = relativeDataDir;
         EnvironmentFile = cfg.environmentFile;
 
         ExecStart = ''
-          ${pkgs.mautrix-telegram}/bin/mautrix-telegram \
+          ${pkg}/bin/mautrix-telegram \
             --config='${settingsFile}'
         '';
       };
