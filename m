From: "eymeric" <hatchchien@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/16] nixos/mautrix: isolate bridge data directories
Date: Fri, 11 Dec 2026 22:12:55 +0000
Message-ID: <601053.patch.610124b2e9a3@nixpkgs.nixlore.dev>
In-Reply-To: <601053@nixpkgs.nixlore.dev>
References: <601053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601053/commits/610124b2e9a32bb948058450567f089d66ba0e8f
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: opencode (GPT-6.1 Sol)
Assisted-by: Antigravity (Gemini 4 Neon)
Assisted-by: OpenCode (GPT-6.2 Sol)
---
 .../services/matrix/mautrix/common.nix        |  50 ++++++--
 .../services/matrix/mautrix/discord.md        |   8 +-
 .../services/matrix/mautrix/discord.nix       | 118 +++++++++++-------
 nixos/tests/matrix/mautrix-discord.nix        |  27 +++-
 4 files changed, 136 insertions(+), 67 deletions(-)

diff --git a/nixos/modules/services/matrix/mautrix/common.nix b/nixos/modules/services/matrix/mautrix/common.nix
index 85a415d61510..e5415c17f48d 100644
--- a/nixos/modules/services/matrix/mautrix/common.nix
+++ b/nixos/modules/services/matrix/mautrix/common.nix
@@ -52,6 +52,22 @@ let
     dataDir:
     lib.removeSuffix "/" (if lib.hasPrefix "/" dataDir then dataDir else "/var/lib/${dataDir}");
 
+  pathsOverlap = a: b: lib.hasPrefix "${a}/" "${b}/" || lib.hasPrefix "${b}/" "${a}/";
+
+  enabledDataDirs =
+    services:
+    let
+      bridges = [
+        "discord"
+        "signal"
+        "telegram"
+        "whatsapp"
+      ];
+      dirs = cfg: lib.optional cfg.enable (resolveDataDir cfg.dataDir);
+    in
+    lib.concatMap (name: dirs services."mautrix-${name}") bridges
+    ++ lib.concatMap dirs (lib.attrValues services.mautrix-meta.instances);
+
   formatHost = host: if lib.hasInfix ":" host && !(lib.hasPrefix "[" host) then "[${host}]" else host;
 
   connectHost =
@@ -201,6 +217,11 @@ let
         description = ''
           Absolute path to the directory where the bridge stores its database
           and runtime configuration.
+
+          If you override the default path, create a dedicated directory owned
+          by the bridge user (`${serviceName}`) before starting the service.
+          The module does not change the owner or permissions of a custom path.
+          Do not use symlinks, whitespace, or systemd specifiers in this path.
         '';
       };
 
@@ -334,7 +355,7 @@ let
       legacyRegistration = "${dataDir}/${registrationName}-registration.yaml";
       importUnit = "${unit}-import-registration";
       dataDir = resolveDataDir bridgeCfg.dataDir;
-      isUnderVarLib = lib.hasPrefix "/var/lib/" dataDir;
+      managedDataDir = dataDir == "/var/lib/${unit}";
       settingsFile = "${dataDir}/config.yaml";
       configFile = format.generate "${unit}.json" bridgeCfg.settings;
       envFiles =
@@ -351,9 +372,9 @@ let
           WorkingDirectory = dataDir;
         }
         // (
-          if isUnderVarLib then
+          if managedDataDir then
             {
-              StateDirectory = lib.removePrefix "/var/lib/" dataDir;
+              StateDirectory = unit;
               StateDirectoryMode = "0750";
             }
           else
@@ -400,11 +421,9 @@ let
         }
         {
           assertion =
-            dataDir != ""
-            && dataDir != "/var/lib"
-            && !(lib.hasPrefix "${dataDir}/" "/var/lib/mautrix-registrations/")
-            && !(lib.hasPrefix "/var/lib/mautrix-registrations/" "${dataDir}/")
-            && !lib.hasInfix "//" dataDir
+            builtins.match "/([-a-zA-Z0-9._]+/)+[-a-zA-Z0-9._]+" dataDir != null
+            && !(pathsOverlap dataDir "/var/lib/mautrix-registrations")
+            && (unit == "mautrix-discord" || !(pathsOverlap dataDir "/var/lib/mautrix-discord"))
             && !lib.any (
               part:
               lib.elem part [
@@ -412,7 +431,12 @@ let
                 ".."
               ]
             ) (lib.splitString "/" dataDir);
-          message = "${optionPath}.dataDir must be a dedicated directory outside the registration tree without '.', '..', or empty path segments.";
+          message = "${optionPath}.dataDir must be a dedicated absolute path with at least two components, using letters, digits, dots, underscores or hyphens, outside other bridges' reserved state.";
+        }
+        {
+          assertion =
+            lib.length (lib.filter (pathsOverlap dataDir) (enabledDataDirs nixosConfig.services)) == 1;
+          message = "${optionPath}.dataDir must not coincide with or contain another enabled Mautrix bridge's data directory, or be contained in one.";
         }
       ]
       ++ extraAssertions;
@@ -445,8 +469,6 @@ let
         ${registrar} = { };
       };
 
-      tmpfilesRules = lib.optional (!isUnderVarLib) "d ${dataDir} 0750 ${unit} ${unit} -";
-
       services = {
         # Read old files as their original owner, never as root. On subsequent
         # boots the registrar's own copy is authoritative.
@@ -522,6 +544,11 @@ let
           ++ extraPackages;
           environment.HOME = dataDir;
           preStart = ''
+            if [ "$(realpath -e -- ${lib.escapeShellArg dataDir})" != ${lib.escapeShellArg dataDir} ] \
+              || [ ! -O . ]; then
+              printf '%s\n' ${lib.escapeShellArg "Use a real directory owned by ${unit} for dataDir: ${dataDir}"} >&2
+              exit 1
+            fi
             install -m0600 ${lib.escapeShellArg "${registrationDir}/config.yaml"} config.yaml.new
             mv -T config.yaml.new config.yaml
           '';
@@ -557,7 +584,6 @@ let
           matrix-synapse.extraGroups = map (b: b.registrar) registered;
         };
       users.groups = lib.foldl' (acc: b: acc // b.group) { } built;
-      systemd.tmpfiles.rules = lib.concatMap (b: b.tmpfilesRules) built;
       services.matrix-synapse = lib.mkIf (registered != [ ]) {
         settings.app_service_config_files = map (b: b.registrationFile) registered;
       };
diff --git a/nixos/modules/services/matrix/mautrix/discord.md b/nixos/modules/services/matrix/mautrix/discord.md
index 16335bc7a005..ac91aeae9e88 100644
--- a/nixos/modules/services/matrix/mautrix/discord.md
+++ b/nixos/modules/services/matrix/mautrix/discord.md
@@ -11,7 +11,7 @@
 The common setup is to enable the bridge, point it at your homeserver, and set the permissions you want to allow:
 
 1. Set `services.mautrix-discord.enable` to `true`.
-2. Set `services.mautrix-discord.settings.homeserver.address` and `services.mautrix-discord.settings.homeserver.domain` (auto-detected when a local Synapse or Conduit is enabled).
+2. Set `services.mautrix-discord.settings.homeserver.address` to the client API URL and `services.mautrix-discord.settings.homeserver.domain` to the Matrix server name. Both are detected for a default local Synapse or Conduit installation.
 3. Override `services.mautrix-discord.settings.bridge.permissions` if the default relay permissions do not fit your deployment.
 
 The module provides sensible defaults for the appservice listener, registration tokens, and relay permissions.
@@ -39,9 +39,11 @@ The module provides sensible defaults for the appservice listener, registration
 
 ### Server Defaults {#module-services-mautrix-discord-server-defaults}
 
-By default, the bridge listens on `0.0.0.0:29334` (advertised as `http://127.0.0.1:29334`) and generates its appservice tokens automatically.
+By default, the bridge listens on `127.0.0.1:29334` and generates its appservice tokens automatically. If Synapse runs on another host, set `settings.appservice.hostname` to the bridge interface it can reach and `settings.appservice.address` to the URL Synapse should use.
 
-## Authentication {#module-services-mautrix-discord-authentication}
+## Database {#module-services-mautrix-discord-authentication}
+
+The default SQLite file is `/var/lib/mautrix-discord/mautrix-discord.db`, even when `dataDir` is set elsewhere. To move it, stop the bridge, back up and migrate the database, and set `settings.appservice.database.uri` to the new location.
 
 If you want to store the bridge database outside the default SQLite file, set `settings.appservice.database` to use PostgreSQL instead of SQLite:
 
diff --git a/nixos/modules/services/matrix/mautrix/discord.nix b/nixos/modules/services/matrix/mautrix/discord.nix
index 742c2484c915..c02fa0fe9fec 100644
--- a/nixos/modules/services/matrix/mautrix/discord.nix
+++ b/nixos/modules/services/matrix/mautrix/discord.nix
@@ -6,58 +6,82 @@
 }:
 let
   common = import ./common.nix { inherit lib pkgs; };
+  cfg = config.services.mautrix-discord;
+  databaseDir = "/var/lib/mautrix-discord";
 in
-common.mkBridge {
-  nixosConfig = config;
-  name = "discord";
-  schema = "legacy";
-  description = "Mautrix-Discord, a Matrix-Discord puppeting/relaybot bridge";
-  extraPackages = [ pkgs.lottieconverter ];
-  defaultSettings = {
-    appservice = {
-      hostname = "0.0.0.0";
-      port = 29334;
-      id = "discord";
-      database.type = "sqlite3";
-      bot = {
-        username = "discordbot";
-        displayname = "Discord bridge bot";
-        avatar = "mxc://maunium.net/nIdEykemnwdisvHbpxflpDlC";
+{
+  imports = [
+    (common.mkBridge {
+      nixosConfig = config;
+      name = "discord";
+      schema = "legacy";
+      description = "Mautrix-Discord, a Matrix-Discord puppeting/relaybot bridge";
+      extraPackages = [ pkgs.lottieconverter ];
+      defaultSettings = {
+        appservice = {
+          port = 29334;
+          id = "discord";
+          database = {
+            type = "sqlite3";
+            uri = "file:${databaseDir}/mautrix-discord.db?_txlock=immediate";
+          };
+          bot = {
+            username = "discordbot";
+            displayname = "Discord bridge bot";
+            avatar = "mxc://maunium.net/nIdEykemnwdisvHbpxflpDlC";
+          };
+        };
+        bridge.permissions."*" = "relay";
       };
-    };
-    bridge.permissions."*" = "relay";
-  };
-  settingsDescription = ''
-    {file}`config.yaml` configuration as a Nix attribute set.
+      settingsDescription = ''
+        {file}`config.yaml` configuration as a Nix attribute set.
+
+        Configuration options should match those described in
+        [example-config.yaml](https://github.com/mautrix/discord/blob/main/example-config.yaml).
 
-    Configuration options should match those described in
-    [example-config.yaml](https://github.com/mautrix/discord/blob/main/example-config.yaml).
+        Secret tokens should be specified using {option}`environmentFiles`
+        instead of this world-readable attribute set.
+      '';
+      settingsExample = lib.literalExpression ''
+        {
+          homeserver = {
+            address = "http://localhost:8008";
+            domain = "example.com";
+          };
 
-    Secret tokens should be specified using {option}`environmentFiles`
-    instead of this world-readable attribute set.
-  '';
-  settingsExample = lib.literalExpression ''
-    {
-      homeserver = {
-        address = "http://localhost:8008";
-        domain = "example.com";
+          bridge.permissions = {
+            "example.com" = "user";
+            "@admin:example.com" = "admin";
+          };
+        }
+      '';
+      settingsDefaultText = lib.literalMD ''
+        Default SQLite database under `/var/lib/mautrix-discord`, appservice listening on
+        `127.0.0.1:29334`, stdout logging, and
+        `bridge.permissions."*" = "relay"`.
+      '';
+      meta = {
+        doc = ./discord.md;
+        maintainers = with lib.maintainers; [
+          eymeric
+          mistyttm
+        ];
       };
+    })
+  ];
 
-      bridge.permissions = {
-        "example.com" = "user";
-        "@admin:example.com" = "admin";
+  # Older configurations could move the runtime files without moving SQLite.
+  systemd.services.mautrix-discord =
+    lib.mkIf
+      (
+        cfg.enable
+        && common.resolveDataDir cfg.dataDir != databaseDir
+        && lib.hasPrefix "file:${databaseDir}/" cfg.settings.appservice.database.uri
+      )
+      {
+        serviceConfig = {
+          StateDirectory = [ "mautrix-discord" ];
+          StateDirectoryMode = "0750";
+        };
       };
-    }
-  '';
-  settingsDefaultText = lib.literalMD ''
-    Default SQLite database under `dataDir`, appservice listening on
-    `0.0.0.0:29334` (`http://127.0.0.1:<port>`), stdout logging, and
-    `bridge.permissions."*" = "relay"`.
-  '';
-  meta = {
-    doc = ./discord.md;
-    maintainers = with lib.maintainers; [
-      mistyttm
-    ];
-  };
 }
diff --git a/nixos/tests/matrix/mautrix-discord.nix b/nixos/tests/matrix/mautrix-discord.nix
index 94112bfff5f5..40517e94f2c0 100644
--- a/nixos/tests/matrix/mautrix-discord.nix
+++ b/nixos/tests/matrix/mautrix-discord.nix
@@ -4,7 +4,7 @@ let
 in
 {
   name = "mautrix-discord";
-  meta.maintainers = pkgs.mautrix-discord.meta.maintainers;
+  meta.maintainers = pkgs.mautrix-discord.meta.maintainers ++ [ pkgs.lib.maintainers.eymeric ];
 
   nodes = {
     homeserver =
@@ -62,10 +62,6 @@ in
                 avatar = "mxc://maunium.net/nIdEykemnwdisvHbpxflpDlC";
               };
 
-              database = {
-                type = "sqlite3";
-                uri = "file:/var/lib/mautrix-discord/mautrix-discord.db?_txlock=immediate";
-              };
             };
 
             bridge = {
@@ -88,6 +84,11 @@ in
           };
         };
 
+        specialisation.custom-data-dir.configuration = {
+          services.mautrix-discord.dataDir = "/srv/discord";
+          systemd.tmpfiles.rules = [ "d /srv/discord 0750 mautrix-discord mautrix-discord -" ];
+        };
+
         networking.firewall.allowedTCPPorts = [
           8008
           8009
@@ -267,5 +268,21 @@ in
 
     with subtest("test basic matrix functionality"):
         client.succeed("do_test ${homeserverUrl} >&2")
+
+    with subtest("changing dataDir keeps the existing SQLite database"):
+        db = "/var/lib/mautrix-discord/mautrix-discord.db"
+        inode = homeserver.succeed(f"stat -c '%d:%i' {db}").strip()
+        homeserver.succeed("/run/booted-system/specialisation/custom-data-dir/bin/switch-to-configuration test >&2")
+        homeserver.wait_for_open_port(8009)
+        homeserver.succeed("test -s /srv/discord/config.yaml && test ! -e /srv/discord/mautrix-discord.db")
+        pid = homeserver.succeed("systemctl show -p MainPID --value mautrix-discord").strip()
+        homeserver.succeed(f"stat -Lc '%d:%i' /proc/{pid}/fd/* | grep -Fx {inode}")
+
+    with subtest("the bridge does not take ownership of a custom data directory"):
+        homeserver.succeed("systemctl stop mautrix-discord.service")
+        # A root-owned, writable directory must not pass the ownership check.
+        homeserver.succeed("chown root:mautrix-discord /srv/discord && chmod 0770 /srv/discord")
+        homeserver.fail("systemctl start mautrix-discord.service")
+        assert homeserver.succeed("stat -c '%U:%a' /srv/discord").strip() == "root:770"
   '';
 }
