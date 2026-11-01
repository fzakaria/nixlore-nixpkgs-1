From: "Bart Oostveen" <bart@bartoostveen.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] mautrix-telegram: 0.15.3 -> 26.09
Date: Sun, 01 Nov 2026 14:10:06 +0000
Message-ID: <581772.patch.9acba2a80b07@nixpkgs.nixlore.dev>
In-Reply-To: <581772@nixpkgs.nixlore.dev>
References: <581772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581772/commits/9acba2a80b078d207d4982fc6d550570bdc7e1fd
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Based-on: 017ac895a3eb955591a6e9fe30a5ad73c062fd91

Co-authored-by: eymeric <hatchchien@protonmail.com>
Assisted-by: opencode (GPT-6.1 Sol)
Assisted-by: Antigravity (Gemini 4 Neon)
Assisted-by: OpenCode (GPT-6.2 Sol)
---
 doc/release-notes/rl-2705.section.md          |   4 +
 nixos/doc/manual/redirects.json               |   6 +
 .../manual/release-notes/rl-2705.section.md   |   4 +
 nixos/modules/module-list.nix                 |  10 +-
 .../services/matrix/mautrix-discord.md        | 156 -----
 .../services/matrix/mautrix-discord.nix       | 324 ---------
 .../modules/services/matrix/mautrix-meta.nix  | 626 ------------------
 .../modules/services/matrix/mautrix-signal.md |  32 -
 .../services/matrix/mautrix-signal.nix        | 277 --------
 .../services/matrix/mautrix-telegram.nix      | 259 --------
 .../services/matrix/mautrix-whatsapp.md       |  32 -
 .../services/matrix/mautrix-whatsapp.nix      | 279 --------
 .../services/matrix/mautrix/common.nix        | 328 +++++++++
 .../services/matrix/mautrix/discord.md        | 156 +++++
 .../services/matrix/mautrix/discord.nix       | 295 +++++++++
 .../modules/services/matrix/mautrix/meta.nix  | 582 ++++++++++++++++
 .../modules/services/matrix/mautrix/signal.md |  32 +
 .../services/matrix/mautrix/signal.nix        |  28 +
 .../services/matrix/mautrix/telegram.md       |  36 +
 .../services/matrix/mautrix/telegram.nix      |  55 ++
 .../services/matrix/mautrix/whatsapp.md       |  32 +
 .../services/matrix/mautrix/whatsapp.nix      |  31 +
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/matrix/mautrix-telegram.nix       |  52 ++
 .../0001-Re-add-entrypoint.patch              |  27 -
 .../0002-use-importlib-resources.patch        |  36 -
 pkgs/by-name/ma/mautrix-telegram/package.nix  | 126 ++--
 27 files changed, 1685 insertions(+), 2141 deletions(-)
 delete mode 100644 nixos/modules/services/matrix/mautrix-discord.md
 delete mode 100644 nixos/modules/services/matrix/mautrix-discord.nix
 delete mode 100644 nixos/modules/services/matrix/mautrix-meta.nix
 delete mode 100644 nixos/modules/services/matrix/mautrix-signal.md
 delete mode 100644 nixos/modules/services/matrix/mautrix-signal.nix
 delete mode 100644 nixos/modules/services/matrix/mautrix-telegram.nix
 delete mode 100644 nixos/modules/services/matrix/mautrix-whatsapp.md
 delete mode 100644 nixos/modules/services/matrix/mautrix-whatsapp.nix
 create mode 100644 nixos/modules/services/matrix/mautrix/common.nix
 create mode 100644 nixos/modules/services/matrix/mautrix/discord.md
 create mode 100644 nixos/modules/services/matrix/mautrix/discord.nix
 create mode 100644 nixos/modules/services/matrix/mautrix/meta.nix
 create mode 100644 nixos/modules/services/matrix/mautrix/signal.md
 create mode 100644 nixos/modules/services/matrix/mautrix/signal.nix
 create mode 100644 nixos/modules/services/matrix/mautrix/telegram.md
 create mode 100644 nixos/modules/services/matrix/mautrix/telegram.nix
 create mode 100644 nixos/modules/services/matrix/mautrix/whatsapp.md
 create mode 100644 nixos/modules/services/matrix/mautrix/whatsapp.nix
 create mode 100644 nixos/tests/matrix/mautrix-telegram.nix
 delete mode 100644 pkgs/by-name/ma/mautrix-telegram/0001-Re-add-entrypoint.patch
 delete mode 100644 pkgs/by-name/ma/mautrix-telegram/0002-use-importlib-resources.patch

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index 1398cd082f29..362322a56a92 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -10,6 +10,10 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
+- `mautrix-telegram` 26.09 replaces the Python bridge with the Go rewrite. Back up
+  the database, configuration, and appservice registration before upgrading. See
+  the [upstream migration notes](https://github.com/mautrix/telegram/releases/tag/v0.2604.0).
+
 - `nvtopPackages` has been replaced by a single `nvtop` package that supports all GPU families.
   `nvtopPackages.full` and the per-family variants are now deprecated aliases of `nvtop`.
   Use `nvtop.override` to disable the GPU families you don't need, for example `nvtop.override { nvidia = false; }`.
diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
index 0d3767a0d5c3..55f544972dc5 100644
--- a/nixos/doc/manual/redirects.json
+++ b/nixos/doc/manual/redirects.json
@@ -1668,6 +1668,12 @@
   "module-services-mautrix-signal-migrate-configuration": [
     "index.html#module-services-mautrix-signal-migrate-configuration"
   ],
+  "module-services-mautrix-telegram": [
+    "index.html#module-services-mautrix-telegram"
+  ],
+  "module-services-mautrix-telegram-migrate": [
+    "index.html#module-services-mautrix-telegram-migrate"
+  ],
   "module-services-mautrix-whatsapp": [
     "index.html#module-services-mautrix-whatsapp"
   ],
diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index f5dfe90c7fbb..1714df106c7a 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -35,6 +35,10 @@
 
 - `shellhub-agent` was updated to 0.32.0. The agent now refuses a plain `http://` value for [](#opt-services.shellhub-agent.server) on a host that is not loopback. To keep a plain HTTP server, set `systemd.services.shellhub-agent.environment.SHELLHUB_ALLOW_INSECURE_SERVER = "true"`. SFTP for accounts with a restricted shell (for example `nologin` or `git-shell`) now needs `SHELLHUB_SFTP_ALLOW_RESTRICTED_SHELLS = "true"` in the same place.
 
+- `services.mautrix-telegram` now uses the Go bridge. Update the Python settings
+  and migrate the database before enabling it. See
+  [Migrate from the Python bridge](#module-services-mautrix-telegram-migrate).
+
 ## Other Notable Changes {#sec-release-27.05-notable-changes}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index f94da27e010a..0f43149d2d2f 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -857,11 +857,11 @@
   ./services/matrix/matrix-alertmanager.nix
   ./services/matrix/matrix-authentication-service.nix
   ./services/matrix/maubot.nix
-  ./services/matrix/mautrix-discord.nix
-  ./services/matrix/mautrix-meta.nix
-  ./services/matrix/mautrix-signal.nix
-  ./services/matrix/mautrix-telegram.nix
-  ./services/matrix/mautrix-whatsapp.nix
+  ./services/matrix/mautrix/discord.nix
+  ./services/matrix/mautrix/meta.nix
+  ./services/matrix/mautrix/signal.nix
+  ./services/matrix/mautrix/telegram.nix
+  ./services/matrix/mautrix/whatsapp.nix
   ./services/matrix/mjolnir.nix
   ./services/matrix/pantalaimon.nix
   ./services/matrix/rust-federation-tester.nix
diff --git a/nixos/modules/services/matrix/mautrix-discord.md b/nixos/modules/services/matrix/mautrix-discord.md
deleted file mode 100644
index ef356f600da7..000000000000
--- a/nixos/modules/services/matrix/mautrix-discord.md
+++ /dev/null
@@ -1,156 +0,0 @@
-# Mautrix-Discord {#module-services-mautrix-discord}
-
-*Source:* {file}`modules/services/matrix/mautrix-discord`
-
-*Upstream documentation:* <https://docs.mau.fi/bridges/go/discord/index.html>
-
-[Mautrix-Discord](https://github.com/mautrix/discord) is a Matrix-Discord bridge.
-
-## Basic Usage {#module-services-mautrix-discord-basic-usage}
-
-The common setup is to enable the bridge, point it at your homeserver, and set the permissions you want to allow:
-
-1. Set `services.mautrix-discord.enable` to `true`.
-2. Set `services.mautrix-discord.settings.homeserver.address` and `services.mautrix-discord.settings.homeserver.domain`.
-3. Override `services.mautrix-discord.settings.bridge.permissions` if the default relay permissions do not fit your deployment.
-
-The module provides sensible defaults for the appservice listener, registration tokens, and relay permissions.
-
-### Basic Example {#module-services-mautrix-discord-basic-example}
-
-```nix
-{
-  services.mautrix-discord = {
-    enable = true;
-    registerToSynapse = true;
-    settings = {
-      homeserver = {
-        address = "http://localhost:8008";
-        domain = "example.com";
-      };
-      bridge.permissions = {
-        "example.com" = "user";
-        "@admin:example.com" = "admin";
-      };
-    };
-  };
-}
-```
-
-### Server Defaults {#module-services-mautrix-discord-server-defaults}
-
-By default, the bridge listens on `http://localhost:29334` and generates its appservice tokens automatically.
-
-## Authentication {#module-services-mautrix-discord-authentication}
-
-If you want to store the bridge database outside the default SQLite file, set `settings.appservice.database` to use PostgreSQL instead of SQLite:
-
-```nix
-{
-  services.mautrix-discord.settings.appservice.database = {
-    type = "postgres";
-    uri = "postgresql:///mautrix-discord?host=/run/postgresql";
-  };
-}
-```
-
-If the connection needs a password, combine it with `services.mautrix-discord.environmentFile`:
-
-```nix
-{
-  services.mautrix-discord = {
-    environmentFile = "/run/secrets/mautrix-discord-env";
-    settings.appservice.database.uri = "postgresql://mautrix:$DB_PASSWORD@localhost/mautrix-discord";
-  };
-}
-```
-
-Use `services.mautrix-discord.environmentFile` for any secret you do not want in the Nix store.
-This includes database passwords, shared secrets, and similar values.
-
-Example:
-
-```nix
-{
-  services.mautrix-discord = {
-    environmentFile = "/run/secrets/mautrix-discord-env";
-    settings.bridge.login_shared_secret_map = {
-      "example.com" = "$SHARED_SECRET";
-    };
-  };
-}
-```
-
-## Bridge Setup {#module-services-mautrix-discord-setup}
-
-After the service starts, open a chat with `@discordbot:example.com`, send `login`, and follow the instructions to link your Discord account.
-
-For more detail, see the [Mautrix-Discord documentation](https://docs.mau.fi/bridges/go/discord/index.html).
-
-## Advanced Configuration {#module-services-mautrix-discord-advanced}
-
-The upstream default configuration is available at [example-config.yaml](https://github.com/mautrix/discord/blob/main/example-config.yaml). To print the generated default configuration from the package, run:
-
-```bash
-nix-shell -p mautrix-discord --run "mautrix-discord -e"
-```
-
-### Encryption {#module-services-mautrix-discord-encryption}
-
-```nix
-{
-  services.mautrix-discord.settings.bridge.encryption = {
-    allow = true;
-    default = true;
-    require = false;
-  };
-}
-```
-
-Encryption needs additional bridge-side setup. See the [bridge encryption documentation](https://docs.mau.fi/bridges/general/end-to-bridge-encryption.html) for details.
-
-### Backfill {#module-services-mautrix-discord-backfill}
-
-```nix
-{
-  services.mautrix-discord.settings.bridge.backfill.forward_limits.initial = {
-    dm = 50;
-    channel = 50;
-    thread = 50;
-  };
-}
-```
-
-### Double Puppeting {#module-services-mautrix-discord-double-puppet}
-
-```nix
-{
-  services.mautrix-discord = {
-    environmentFile = "/run/secrets/mautrix-discord-env";
-    settings.bridge.login_shared_secret_map = {
-      "example.com" = "$SHARED_SECRET";
-    };
-  };
-}
-```
-where  `/run/secrets/mautrix-discord-env` contains
-```
-SHARED_SECRET=aProtectedSecret
-```
-
-## Synapse Integration {#module-services-mautrix-discord-synapse}
-
-When `services.mautrix-discord.registerToSynapse` is `true`, the bridge writes its registration file automatically and Synapse picks it up.
-
-If Synapse is enabled, this option defaults to `true`.
-
-## Troubleshooting {#module-services-mautrix-discord-troubleshooting}
-
-- View logs with `journalctl -u mautrix-discord.service -f`.
-- Check `systemctl status mautrix-discord` if the bridge does not start.
-- Verify the homeserver can reach the configured appservice address.
-- Ensure the registration file exists and Synapse can read it.
-
-For more help, see the
-[Mautrix-Discord documentation](https://docs.mau.fi/bridges/go/discord/index.html)
-or the support room at [#discord:maunium.net](https://matrix.to/#/#discord:maunium.net).
diff --git a/nixos/modules/services/matrix/mautrix-discord.nix b/nixos/modules/services/matrix/mautrix-discord.nix
deleted file mode 100644
index 5ed5e4ae54ce..000000000000
--- a/nixos/modules/services/matrix/mautrix-discord.nix
+++ /dev/null
@@ -1,324 +0,0 @@
-{
-  lib,
-  config,
-  pkgs,
-  ...
-}:
-let
-  defaultDataDir = "/var/lib/mautrix-discord";
-  cfg = config.services.mautrix-discord;
-  dataDir = cfg.dataDir;
-  format = pkgs.formats.yaml { };
-  serviceDependencies = [
-    "mautrix-discord-registration.service"
-  ]
-  ++ (lib.lists.optional config.services.matrix-synapse.enable config.services.matrix-synapse.serviceUnit)
-  ++ (lib.lists.optional config.services.matrix-conduit.enable "matrix-conduit.service")
-  ++ (lib.lists.optional config.services.dendrite.enable "dendrite.service");
-
-  registrationFile = "${dataDir}/discord-registration.yaml";
-
-  settingsFile = "${dataDir}/config.yaml";
-  settingsFileUnformatted = format.generate "discord-config-unsubstituted.yaml" cfg.settings;
-  default_token = "This value is generated when generating the registration";
-  settingsDefault = {
-    homeserver = {
-      address = "";
-      domain = "";
-    };
-
-    appservice = {
-      address = "http://localhost:29334";
-      hostname = "0.0.0.0";
-      port = 29334;
-      database = {
-        type = "sqlite3";
-        uri = "file:${defaultDataDir}/mautrix-discord.db?_txlock=immediate";
-      };
-      id = "discord";
-      bot = {
-        username = "discordbot";
-        displayname = "Discord bridge bot";
-        avatar = "mxc://maunium.net/nIdEykemnwdisvHbpxflpDlC";
-      };
-      as_token = default_token;
-      hs_token = default_token;
-    };
-
-    bridge.permissions."*" = "relay";
-
-    logging = {
-      min_level = "info";
-      writers = [
-        {
-          type = "stdout";
-          format = "pretty-colored";
-          time_format = " ";
-        }
-      ];
-    };
-  };
-in
-{
-  options = {
-    services.mautrix-discord = {
-      enable = lib.mkEnableOption "Mautrix-Discord, a Matrix-Discord puppeting/relay-bot bridge";
-
-      package = lib.mkPackageOption pkgs "mautrix-discord" { };
-
-      settings = lib.mkOption {
-        apply = lib.recursiveUpdate settingsDefault;
-        type = format.type;
-        default = settingsDefault;
-        example = lib.literalExpression ''
-          {
-            homeserver = {
-              address = "http://localhost:8008";
-              domain = "example.com";
-            };
-
-            bridge.permissions = {
-              "example.com" = "user";
-              "@admin:example.com" = "admin";
-            };
-          }
-        '';
-        description = ''
-          {file}`config.yaml` configuration as a Nix attribute set.
-
-          Configuration options should match those described in
-          [example-config.yaml](https://github.com/mautrix/discord/blob/main/example-config.yaml).
-
-          Secret tokens should be specified using {option}`environmentFile`
-          instead of this world-readable attribute set.
-        '';
-      };
-
-      registerToSynapse = lib.mkOption {
-        type = lib.types.bool;
-        default = config.services.matrix-synapse.enable;
-        defaultText = lib.literalExpression "config.services.matrix-synapse.enable";
-        description = ''
-          Whether to add the bridge's app service registration file to
-          `services.matrix-synapse.settings.app_service_config_files`.
-        '';
-      };
-
-      dataDir = lib.mkOption {
-        type = lib.types.path;
-        default = defaultDataDir;
-        defaultText = defaultDataDir;
-        description = "Directory to store the bridge's data.";
-      };
-
-      # TODO: Get upstream to add an environment File option. Refer to https://github.com/NixOS/nixpkgs/pull/404871#issuecomment-2895663652 and https://github.com/mautrix/discord/issues/187
-      environmentFile = lib.mkOption {
-        type = lib.types.nullOr lib.types.path;
-        default = null;
-        description = ''
-          File containing environment variables for secret substitution.
-          Variables in the config like `$VARIABLE` will be replaced.
-        '';
-      };
-
-    };
-  };
-  config = lib.mkIf cfg.enable {
-
-    assertions = [
-      {
-        assertion =
-          cfg.settings.homeserver.address or "" != "" && cfg.settings.homeserver.domain or "" != "";
-        message = "services.mautrix-discord.settings.homeserver.{address,domain} must be set.";
-      }
-    ];
-
-    users.users.mautrix-discord = {
-      isSystemUser = true;
-      group = "mautrix-discord";
-      home = dataDir;
-      description = "Mautrix-Discord bridge user";
-    };
-
-    users.groups.mautrix-discord = { };
-
-    services.matrix-synapse = lib.mkIf cfg.registerToSynapse {
-      settings.app_service_config_files = [ registrationFile ];
-    };
-
-    systemd.tmpfiles.rules = [
-      "d ${cfg.dataDir} 770 mautrix-discord mautrix-discord -"
-    ];
-
-    systemd.services = {
-      matrix-synapse = lib.mkIf cfg.registerToSynapse {
-        serviceConfig.SupplementaryGroups = [
-          "mautrix-discord"
-        ];
-        # Make synapse depend on the registration service when auto-registering
-        wants = [ "mautrix-discord-registration.service" ];
-        after = [ "mautrix-discord-registration.service" ];
-      };
-
-      mautrix-discord-registration = {
-        description = "Mautrix-Discord registration generation service";
-
-        wantedBy = lib.mkIf cfg.registerToSynapse [ "multi-user.target" ];
-        before = lib.mkIf cfg.registerToSynapse [ "matrix-synapse.service" ];
-
-        path = [
-          pkgs.yq
-          pkgs.envsubst
-          cfg.package
-        ];
-
-        script = ''
-          # substitute the settings file by environment variables
-          # in this case read from EnvironmentFile
-          rm -f '${settingsFile}'
-          old_umask=$(umask)
-          umask 0177
-
-          envsubst -o '${settingsFile}' -i '${settingsFileUnformatted}'
-
-          # Check if config has tokens or uses defaults
-          as_token=$(yq -r '.appservice.as_token' '${settingsFile}')
-          hs_token=$(yq -r '.appservice.hs_token' '${settingsFile}')
-          config_has_tokens=$([[ "$as_token" != "${default_token}" && "$as_token" != "null" && "$hs_token" != "${default_token}" && "$hs_token" != "null" ]] && echo "true" || echo "false")
-
-          if [[ -f '${registrationFile}' ]]; then
-            registration_exists="true"
-          else
-            registration_exists="false"
-          fi
-
-          echo "Config has tokens: $config_has_tokens, Registration exists: $registration_exists"
-
-          # If config has default tokens but registration exists, restore tokens from registration
-          if [[ $config_has_tokens == "false" && $registration_exists == "true" ]]; then
-            echo "Restoring tokens from existing registration"
-            yq -sY '.[0].appservice.as_token = .[1].as_token | .[0].appservice.hs_token = .[1].hs_token | .[0]' \
-              '${settingsFile}' '${registrationFile}' > '${settingsFile}.tmp'
-            mv '${settingsFile}.tmp' '${settingsFile}'
-          fi
-
-          # If config has default tokens and no registration exists, generate new tokens
-          if [[ $config_has_tokens == "false" && $registration_exists == "false" ]]; then
-            echo "Generating new tokens for first-time setup"
-            # Generate random tokens (64 character alphanumeric strings)
-            new_as_token=$(LC_ALL=C tr -dc 'A-Za-z0-9' < /dev/urandom | head -c 64)
-            new_hs_token=$(LC_ALL=C tr -dc 'A-Za-z0-9' < /dev/urandom | head -c 64)
-
-            # Save generated tokens to config
-            yq -Y ".appservice.as_token = \"$new_as_token\" | .appservice.hs_token = \"$new_hs_token\"" \
-              '${settingsFile}' > '${settingsFile}.tmp'
-            mv '${settingsFile}.tmp' '${settingsFile}'
-
-            # Verify tokens were replaced
-            if [[ $(yq -r '.appservice.as_token' '${settingsFile}') == "${default_token}" ]]; then
-              echo "ERROR: Failed to replace default tokens"
-              exit 1
-            fi
-            echo "Successfully generated and saved new tokens"
-          fi
-
-          # Generate registration file with tokens from config
-          cp '${settingsFile}' '${settingsFile}.tmp'
-          echo "Generating registration file"
-          mautrix-discord --generate-registration --config='${settingsFile}.tmp' --registration='${registrationFile}'
-          rm '${settingsFile}.tmp'
-
-          # Ensure registration file has the same tokens as config (mautrix-discord may regenerate them)
-          yq -sY '.[1].as_token = .[0].appservice.as_token | .[1].hs_token = .[0].appservice.hs_token | .[1]' \
-            '${settingsFile}' '${registrationFile}' > '${registrationFile}.tmp'
-          mv '${registrationFile}.tmp' '${registrationFile}'
-
-          # Application services should not be rate limited by default.
-          yq -Y '.rate_limited = false' '${registrationFile}' > '${registrationFile}.tmp'
-          mv '${registrationFile}.tmp' '${registrationFile}'
-
-          umask $old_umask
-          chmod 640 '${registrationFile}'
-        '';
-
-        serviceConfig = {
-          Type = "oneshot";
-          RemainAfterExit = true;
-          UMask = "027";
-
-          User = "mautrix-discord";
-          Group = "mautrix-discord";
-
-          SystemCallFilter = [ "@system-service" ];
-
-          ProtectSystem = "strict";
-          ProtectHome = true;
-
-          ReadWritePaths = [ dataDir ];
-          StateDirectory = "mautrix-discord";
-          EnvironmentFile = cfg.environmentFile;
-        };
-
-        restartTriggers = [ settingsFileUnformatted ];
-      };
-
-      mautrix-discord = {
-        description = "Mautrix-Discord, a Matrix-Discord puppeting/relaybot bridge";
-
-        wantedBy = [ "multi-user.target" ];
-        wants = [ "network-online.target" ] ++ serviceDependencies;
-        after = [ "network-online.target" ] ++ serviceDependencies;
-        path = [
-          pkgs.lottieconverter
-          pkgs.ffmpeg-headless
-        ];
-
-        serviceConfig = {
-          Type = "simple";
-          User = "mautrix-discord";
-          Group = "mautrix-discord";
-          PrivateUsers = true;
-          Restart = "on-failure";
-          RestartSec = 30;
-          WorkingDirectory = dataDir;
-          ExecStart = ''
-            ${lib.getExe cfg.package} \
-              --config='${settingsFile}'
-          '';
-          EnvironmentFile = cfg.environmentFile;
-
-          ProtectSystem = "strict";
-          ProtectHome = true;
-          ProtectKernelTunables = true;
-          ProtectKernelModules = true;
-          ProtectControlGroups = true;
-          PrivateDevices = true;
-          PrivateTmp = true;
-          RestrictSUIDSGID = true;
-          RestrictRealtime = true;
-          LockPersonality = true;
-          ProtectKernelLogs = true;
-          ProtectHostname = true;
-          ProtectClock = true;
-
-          UMask = "027";
-
-          SystemCallArchitectures = "native";
-          SystemCallErrorNumber = "EPERM";
-          SystemCallFilter = "@system-service";
-          ReadWritePaths = [ cfg.dataDir ];
-        };
-
-        restartTriggers = [ settingsFileUnformatted ];
-      };
-    };
-
-  };
-
-  meta = {
-    maintainers = with lib.maintainers; [
-      mistyttm
-    ];
-    doc = ./mautrix-discord.md;
-  };
-}
diff --git a/nixos/modules/services/matrix/mautrix-meta.nix b/nixos/modules/services/matrix/mautrix-meta.nix
deleted file mode 100644
index 9fbd58b18d2a..000000000000
--- a/nixos/modules/services/matrix/mautrix-meta.nix
+++ /dev/null
@@ -1,626 +0,0 @@
-{
-  config,
-  pkgs,
-  lib,
-  ...
-}:
-
-let
-  settingsFormat = pkgs.formats.yaml { };
-
-  upperConfig = config;
-  cfg = config.services.mautrix-meta;
-  upperCfg = cfg;
-
-  fullDataDir = cfg: "/var/lib/${cfg.dataDir}";
-
-  settingsFile = cfg: "${fullDataDir cfg}/config.yaml";
-  settingsFileUnsubstituted = cfg: settingsFormat.generate "mautrix-meta-config.yaml" cfg.settings;
-
-  metaName = name: "mautrix-meta-${name}";
-  packageName = network: if network == "instagram" then "mautrix-instagram" else "mautrix-meta";
-
-  enabledInstances = lib.filterAttrs (
-    name: config: config.enable
-  ) config.services.mautrix-meta.instances;
-  registerToSynapseInstances = lib.filterAttrs (
-    name: config: config.enable && config.registerToSynapse
-  ) config.services.mautrix-meta.instances;
-in
-{
-  options = {
-    services.mautrix-meta = {
-
-      package = lib.mkPackageOption pkgs "mautrix-meta" { };
-
-      instances = lib.mkOption {
-        type = lib.types.attrsOf (
-          lib.types.submodule (
-            { config, name, ... }:
-            {
-
-              options = {
-
-                enable = lib.mkEnableOption "Mautrix-Meta, a Matrix <-> Facebook and Matrix <-> Instagram hybrid puppeting/relaybot bridge";
-
-                dataDir = lib.mkOption {
-                  type = lib.types.str;
-                  default = metaName name;
-                  description = ''
-                    Path to the directory with database, registration, and other data for the bridge service.
-                    This path is relative to `/var/lib`, it cannot start with `../` (it cannot be outside of `/var/lib`).
-                  '';
-                };
-
-                registrationFile = lib.mkOption {
-                  type = lib.types.path;
-                  readOnly = true;
-                  description = ''
-                    Path to the yaml registration file of the appservice.
-                  '';
-                };
-
-                registerToSynapse = lib.mkOption {
-                  type = lib.types.bool;
-                  default = true;
-                  description = ''
-                    Whether to add registration file to `services.matrix-synapse.settings.app_service_config_files` and
-                    make Synapse wait for registration service.
-                  '';
-                };
-
-                settings = lib.mkOption rec {
-                  apply = lib.recursiveUpdate default;
-                  inherit (settingsFormat) type;
-                  default = {
-                    homeserver = {
-                      software = "standard";
-
-                      domain = "";
-                      address = "";
-                    };
-
-                    appservice = {
-                      id = "";
-
-                      bot = {
-                        username = "";
-                      };
-
-                      hostname = "localhost";
-                      port = 29319;
-                      address = "http://${config.settings.appservice.hostname}:${toString config.settings.appservice.port}";
-                    };
-
-                    bridge = {
-                      permissions = { };
-                    };
-
-                    database = {
-                      type = "sqlite3-fk-wal";
-                      uri = "file:${fullDataDir config}/mautrix-meta.db?_txlock=immediate";
-                    };
-
-                    # Enable encryption by default to make the bridge more secure
-                    encryption = {
-                      allow = true;
-                      default = true;
-                      require = true;
-
-                      # Recommended options from mautrix documentation
-                      # for additional security.
-                      delete_keys = {
-                        dont_store_outbound = true;
-                        ratchet_on_decrypt = true;
-                        delete_fully_used_on_decrypt = true;
-                        delete_prev_on_new_session = true;
-                        delete_on_device_delete = true;
-                        periodically_delete_expired = true;
-                        delete_outdated_inbound = true;
-                      };
-
-                      # TODO: This effectively disables encryption. But this is the value provided when a <0.4 config is migrated. Changing it will corrupt the database.
-                      # https://github.com/mautrix/meta/blob/f5440b05aac125b4c95b1af85635a717cbc6dd0e/cmd/mautrix-meta/legacymigrate.go#L24
-                      # If you wish to encrypt the local database you should set this to an environment variable substitution and reset the bridge or somehow migrate the DB.
-                      pickle_key = "mautrix.bridge.e2ee";
-
-                      verification_levels = {
-                        receive = "cross-signed-tofu";
-                        send = "cross-signed-tofu";
-                        share = "cross-signed-tofu";
-                      };
-                    };
-
-                    logging = {
-                      min_level = "info";
-                      writers = lib.singleton {
-                        type = "stdout";
-                        format = "pretty-colored";
-                        time_format = " ";
-                      };
-                    };
-
-                    network = {
-                      mode = "";
-                    };
-                  };
-                  defaultText = ''
-                    {
-                      homeserver = {
-                        software = "standard";
-                        address = "https://''${config.settings.homeserver.domain}";
-                      };
-
-                      appservice = {
-                        database = {
-                          type = "sqlite3-fk-wal";
-                          uri = "file:''${fullDataDir config}/mautrix-meta.db?_txlock=immediate";
-                        };
-
-                        hostname = "localhost";
-                        port = 29319;
-                        address = "http://''${config.settings.appservice.hostname}:''${toString config.settings.appservice.port}";
-                      };
-
-                      bridge = {
-                        # Require encryption by default to make the bridge more secure
-                        encryption = {
-                          allow = true;
-                          default = true;
-                          require = true;
-
-                          # Recommended options from mautrix documentation
-                          # for optimal security.
-                          delete_keys = {
-                            dont_store_outbound = true;
-                            ratchet_on_decrypt = true;
-                            delete_fully_used_on_decrypt = true;
-                            delete_prev_on_new_session = true;
-                            delete_on_device_delete = true;
-                            periodically_delete_expired = true;
-                            delete_outdated_inbound = true;
-                          };
-
-                          verification_levels = {
-                            receive = "cross-signed-tofu";
-                            send = "cross-signed-tofu";
-                            share = "cross-signed-tofu";
-                          };
-                        };
-                      };
-
-                      logging = {
-                        min_level = "info";
-                        writers = lib.singleton {
-                          type = "stdout";
-                          format = "pretty-colored";
-                          time_format = " ";
-                        };
-                      };
-                    };
-                  '';
-                  description = ''
-                    {file}`config.yaml` configuration as a Nix attribute set.
-                    Configuration options should match those described in the example configuration.
-                    Get an example configuration by executing one of those commands
-                      - `mautrix-meta -c example.yaml --generate-example-config`
-                      - `mautrix-instagram -c example.yaml --generate-example-config`
-
-                    Secret tokens should be specified using {option}`environmentFile`
-                    instead
-                  '';
-                };
-
-                environmentFile = lib.mkOption {
-                  type = lib.types.nullOr lib.types.path;
-                  default = null;
-                  description = ''
-                    File containing environment variables to substitute when copying the configuration
-                    out of Nix store to the `services.mautrix-meta.dataDir`.
-
-                    Can be used for storing the secrets without making them available in the Nix store.
-
-                    For example, you can set `services.mautrix-meta.settings.appservice.as_token = "$MAUTRIX_META_APPSERVICE_AS_TOKEN"`
-                    and then specify `MAUTRIX_META_APPSERVICE_AS_TOKEN="{token}"` in the environment file.
-                    This value will get substituted into the configuration file as as token.
-                  '';
-                };
-
-                serviceDependencies = lib.mkOption {
-                  type = lib.types.listOf lib.types.str;
-                  default = [
-                    config.registrationServiceUnit
-                  ]
-                  ++ (lib.lists.optional upperConfig.services.matrix-synapse.enable upperConfig.services.matrix-synapse.serviceUnit)
-                  ++ (lib.lists.optional upperConfig.services.matrix-conduit.enable "matrix-conduit.service")
-                  ++ (lib.lists.optional upperConfig.services.dendrite.enable "dendrite.service");
-
-                  defaultText = ''
-                    [ config.registrationServiceUnit ] ++
-                    (lib.lists.optional upperConfig.services.matrix-synapse.enable upperConfig.services.matrix-synapse.serviceUnit) ++
-                    (lib.lists.optional upperConfig.services.matrix-conduit.enable "matrix-conduit.service") ++
-                    (lib.lists.optional upperConfig.services.dendrite.enable "dendrite.service");
-                  '';
-                  description = ''
-                    List of Systemd services to require and wait for when starting the application service.
-                  '';
-                };
-
-                serviceUnit = lib.mkOption {
-                  type = lib.types.str;
-                  readOnly = true;
-                  description = ''
-                    The systemd unit (a service or a target) for other services to depend on if they
-                    need to be started after matrix-synapse.
-
-                    This option is useful as the actual parent unit for all matrix-synapse processes
-                    changes when configuring workers.
-                  '';
-                };
-
-                registrationServiceUnit = lib.mkOption {
-                  type = lib.types.str;
-                  readOnly = true;
-                  description = ''
-                    The registration service that generates the registration file.
-
-                    Systemd unit (a service or a target) for other services to depend on if they
-                    need to be started after mautrix-meta registration service.
-
-                    This option is useful as the actual parent unit for all matrix-synapse processes
-                    changes when configuring workers.
-                  '';
-                };
-              };
-
-              config = {
-                serviceUnit = (metaName name) + ".service";
-                registrationServiceUnit = (metaName name) + "-registration.service";
-                registrationFile = (fullDataDir config) + "/meta-registration.yaml";
-              };
-            }
-          )
-        );
-
-        description = ''
-          Configuration of multiple `mautrix-meta` instances.
-          `services.mautrix-meta.instances.facebook` and `services.mautrix-meta.instances.instagram`
-          come preconfigured with network.mode, appservice.id, bot username, display name and avatar.
-        '';
-
-        example = ''
-          {
-            facebook = {
-              enable = true;
-              settings = {
-                homeserver.domain = "example.com";
-              };
-            };
-
-            instagram = {
-              enable = true;
-              settings = {
-                homeserver.domain = "example.com";
-              };
-            };
-
-            messenger = {
-              enable = true;
-              settings = {
-                network.mode = "messenger";
-                homeserver.domain = "example.com";
-                appservice = {
-                  id = "messenger";
-                  bot = {
-                    username = "messengerbot";
-                    displayname = "Messenger bridge bot";
-                    avatar = "mxc://maunium.net/ygtkteZsXnGJLJHRchUwYWak";
-                  };
-                };
-              };
-            };
-          }
-        '';
-      };
-    };
-  };
-
-  config = lib.mkMerge [
-    (lib.mkIf (enabledInstances != { }) {
-      assertions = lib.mkMerge (
-        lib.attrValues (
-          lib.mapAttrs (name: cfg: [
-            {
-              assertion = cfg.settings.homeserver.domain != "" && cfg.settings.homeserver.address != "";
-              message = ''
-                The options with information about the homeserver:
-                `services.mautrix-meta.instances.${name}.settings.homeserver.domain` and
-                `services.mautrix-meta.instances.${name}.settings.homeserver.address` have to be set.
-              '';
-            }
-            {
-              assertion = builtins.elem cfg.settings.network.mode [
-                "facebook"
-                "facebook-tor"
-                "messenger"
-                "instagram"
-              ];
-              message = ''
-                The option `services.mautrix-meta.instances.${name}.settings.network.mode` has to be set
-                to one of: facebook, facebook-tor, messenger, instagram.
-                This configures the mode of the bridge.
-              '';
-            }
-            {
-              assertion = cfg.settings.bridge.permissions != { };
-              message = ''
-                The option `services.mautrix-meta.instances.${name}.settings.bridge.permissions` has to be set.
-              '';
-            }
-            {
-              assertion = cfg.settings.appservice.id != "";
-              message = ''
-                The option `services.mautrix-meta.instances.${name}.settings.appservice.id` has to be set.
-              '';
-            }
-            {
-              assertion = cfg.settings.appservice.bot.username != "";
-              message = ''
-                The option `services.mautrix-meta.instances.${name}.settings.appservice.bot.username` has to be set.
-              '';
-            }
-            {
-              assertion = !(cfg.settings ? bridge.disable_xma);
-              message = ''
-                The option `bridge.disable_xma` has been moved to `network.disable_xma_always`. Please [migrate your configuration](https://github.com/mautrix/meta/releases/tag/v0.4.0). You may wish to use [the auto-migration code](https://github.com/mautrix/meta/blob/f5440b05aac125b4c95b1af85635a717cbc6dd0e/cmd/mautrix-meta/legacymigrate.go#L23) for reference.
-              '';
-            }
-            {
-              assertion = !(cfg.settings ? bridge.displayname_template);
-              message = ''
-                The option `bridge.displayname_template` has been moved to `network.displayname_template`. Please [migrate your configuration](https://github.com/mautrix/meta/releases/tag/v0.4.0). You may wish to use [the auto-migration code](https://github.com/mautrix/meta/blob/f5440b05aac125b4c95b1af85635a717cbc6dd0e/cmd/mautrix-meta/legacymigrate.go#L23) for reference.
-              '';
-            }
-            {
-              assertion = !(cfg.settings ? meta);
-              message = ''
-                The options in `meta` have been moved to `network`. Please [migrate your configuration](https://github.com/mautrix/meta/releases/tag/v0.4.0). You may wish to use [the auto-migration code](https://github.com/mautrix/meta/blob/f5440b05aac125b4c95b1af85635a717cbc6dd0e/cmd/mautrix-meta/legacymigrate.go#L23) for reference.
-              '';
-            }
-          ]) enabledInstances
-        )
-      );
-
-      users.users = lib.mapAttrs' (
-        name: cfg:
-        lib.nameValuePair "mautrix-meta-${name}" {
-          isSystemUser = true;
-          group = "mautrix-meta";
-          extraGroups = [ "mautrix-meta-registration" ];
-          description = "Mautrix-Meta-${name} bridge user";
-        }
-      ) enabledInstances;
-
-      users.groups.mautrix-meta = { };
-      users.groups.mautrix-meta-registration = {
-        members = lib.lists.optional config.services.matrix-synapse.enable "matrix-synapse";
-      };
-
-      services.matrix-synapse = lib.mkIf (config.services.matrix-synapse.enable) (
-        let
-          registrationFiles = lib.attrValues (
-            lib.mapAttrs (name: cfg: cfg.registrationFile) registerToSynapseInstances
-          );
-        in
-        {
-          settings.app_service_config_files = registrationFiles;
-        }
-      );
-
-      systemd.services = lib.mkMerge [
-        {
-          matrix-synapse = lib.mkIf (config.services.matrix-synapse.enable) (
-            let
-              registrationServices = lib.attrValues (
-                lib.mapAttrs (name: cfg: cfg.registrationServiceUnit) registerToSynapseInstances
-              );
-            in
-            {
-              wants = registrationServices;
-              after = registrationServices;
-            }
-          );
-        }
-
-        (lib.mapAttrs' (
-          name: cfg:
-          lib.nameValuePair "${metaName name}-registration" {
-            description = "Mautrix-Meta registration generation service - ${metaName name}";
-
-            path = [
-              pkgs.yq
-              pkgs.envsubst
-              upperCfg.package
-            ];
-
-            script = ''
-              # substitute the settings file by environment variables
-              # in this case read from EnvironmentFile
-              rm -f '${settingsFile cfg}'
-              old_umask=$(umask)
-              umask 0177
-              envsubst \
-                -o '${settingsFile cfg}' \
-                -i '${settingsFileUnsubstituted cfg}'
-
-              config_has_tokens=$(yq '.appservice | has("as_token") and has("hs_token")' '${settingsFile cfg}')
-              registration_already_exists=$([[ -f '${cfg.registrationFile}' ]] && echo "true" || echo "false")
-
-              echo "There are tokens in the config: $config_has_tokens"
-              echo "Registration already existed: $registration_already_exists"
-
-              # tokens not configured from config/environment file, and registration file
-              # is already generated, override tokens in config to make sure they are not lost
-              if [[ $config_has_tokens == "false" && $registration_already_exists == "true" ]]; then
-                echo "Copying as_token, hs_token from registration into configuration"
-                yq -sY '.[0].appservice.as_token = .[1].as_token
-                  | .[0].appservice.hs_token = .[1].hs_token
-                  | .[0]' '${settingsFile cfg}' '${cfg.registrationFile}' \
-                  > '${settingsFile cfg}.tmp'
-                mv '${settingsFile cfg}.tmp' '${settingsFile cfg}'
-              fi
-
-              # make sure --generate-registration does not affect config.yaml
-              cp '${settingsFile cfg}' '${settingsFile cfg}.tmp'
-
-              echo "Generating registration file"
-              ${lib.getExe' upperCfg.package (packageName cfg.settings.network.mode)} \
-                --generate-registration \
-                --config='${settingsFile cfg}.tmp' \
-                --registration='${cfg.registrationFile}'
-
-              rm '${settingsFile cfg}.tmp'
-
-              # no tokens configured, and new were just generated by generate registration for first time
-              if [[ $config_has_tokens == "false" && $registration_already_exists == "false" ]]; then
-                echo "Copying newly generated as_token, hs_token from registration into configuration"
-                yq -sY '.[0].appservice.as_token = .[1].as_token
-                  | .[0].appservice.hs_token = .[1].hs_token
-                  | .[0]' '${settingsFile cfg}' '${cfg.registrationFile}' \
-                  > '${settingsFile cfg}.tmp'
-                mv '${settingsFile cfg}.tmp' '${settingsFile cfg}'
-              fi
-
-              # Make sure correct tokens are in the registration file
-              if [[ $config_has_tokens == "true" || $registration_already_exists == "true" ]]; then
-                echo "Copying as_token, hs_token from configuration to the registration file"
-                yq -sY '.[1].as_token = .[0].appservice.as_token
-                  | .[1].hs_token = .[0].appservice.hs_token
-                  | .[1]' '${settingsFile cfg}' '${cfg.registrationFile}' \
-                  > '${cfg.registrationFile}.tmp'
-                mv '${cfg.registrationFile}.tmp' '${cfg.registrationFile}'
-              fi
-
-              umask $old_umask
-
-              chown :mautrix-meta-registration '${cfg.registrationFile}'
-              chmod 640 '${cfg.registrationFile}'
-            '';
-
-            serviceConfig = {
-              Type = "oneshot";
-              UMask = 27;
-
-              User = "mautrix-meta-${name}";
-              Group = "mautrix-meta";
-
-              SystemCallFilter = [ "@system-service" ];
-
-              ProtectSystem = "strict";
-              ProtectHome = true;
-
-              ReadWritePaths = fullDataDir cfg;
-              StateDirectory = cfg.dataDir;
-              EnvironmentFile = cfg.environmentFile;
-            };
-
-            restartTriggers = [ (settingsFileUnsubstituted cfg) ];
-          }
-        ) enabledInstances)
-
-        (lib.mapAttrs' (
-          name: cfg:
-          lib.nameValuePair "${metaName name}" {
-            description = "Mautrix-Meta bridge - ${metaName name}";
-            wantedBy = [ "multi-user.target" ];
-            wants = [ "network-online.target" ] ++ cfg.serviceDependencies;
-            after = [ "network-online.target" ] ++ cfg.serviceDependencies;
-
-            serviceConfig = {
-              Type = "simple";
-
-              User = "mautrix-meta-${name}";
-              Group = "mautrix-meta";
-              PrivateUsers = true;
-
-              LockPersonality = true;
-              MemoryDenyWriteExecute = true;
-              NoNewPrivileges = true;
-              PrivateDevices = true;
-              PrivateTmp = true;
-              ProtectClock = true;
-              ProtectControlGroups = true;
-              ProtectHome = true;
-              ProtectHostname = true;
-              ProtectKernelLogs = true;
-              ProtectKernelModules = true;
-              ProtectKernelTunables = true;
-              ProtectSystem = "strict";
-              Restart = "on-failure";
-              RestartSec = "30s";
-              RestrictRealtime = true;
-              RestrictSUIDSGID = true;
-              SystemCallArchitectures = "native";
-              SystemCallErrorNumber = "EPERM";
-              SystemCallFilter = [ "@system-service" ];
-              UMask = 27;
-
-              WorkingDirectory = fullDataDir cfg;
-              ReadWritePaths = fullDataDir cfg;
-              StateDirectory = cfg.dataDir;
-              EnvironmentFile = cfg.environmentFile;
-
-              ExecStart = lib.escapeShellArgs [
-                (lib.getExe' upperCfg.package (packageName cfg.settings.network.mode))
-                "--config=${settingsFile cfg}"
-              ];
-            };
-            restartTriggers = [ (settingsFileUnsubstituted cfg) ];
-          }
-        ) enabledInstances)
-      ];
-    })
-    {
-      services.mautrix-meta.instances =
-        let
-          inherit (lib.modules) mkDefault;
-        in
-        {
-          instagram = {
-            settings = {
-              network.mode = mkDefault "instagram";
-
-              appservice = {
-                id = mkDefault "instagram";
-                port = mkDefault 29320;
-                bot = {
-                  username = mkDefault "instagrambot";
-                  displayname = mkDefault "Instagram bridge bot";
-                  avatar = mkDefault "mxc://maunium.net/JxjlbZUlCPULEeHZSwleUXQv";
-                };
-                username_template = mkDefault "instagram_{{.}}";
-              };
-            };
-          };
-          facebook = {
-            settings = {
-              network.mode = mkDefault "facebook";
-
-              appservice = {
-                id = mkDefault "facebook";
-                port = mkDefault 29321;
-                bot = {
-                  username = mkDefault "facebookbot";
-                  displayname = mkDefault "Facebook bridge bot";
-                  avatar = mkDefault "mxc://maunium.net/ygtkteZsXnGJLJHRchUwYWak";
-                };
-                username_template = mkDefault "facebook_{{.}}";
-              };
-            };
-          };
-        };
-    }
-  ];
-
-  meta.maintainers = [ ];
-}
diff --git a/nixos/modules/services/matrix/mautrix-signal.md b/nixos/modules/services/matrix/mautrix-signal.md
deleted file mode 100644
index da65964e1504..000000000000
--- a/nixos/modules/services/matrix/mautrix-signal.md
+++ /dev/null
@@ -1,32 +0,0 @@
-# Mautrix-Signal {#module-services-mautrix-signal}
-
-[Mautrix-Signal](https://github.com/mautrix/signal) is a Matrix-Signal puppeting bridge.
-
-## Configuration {#module-services-mautrix-signal-configuration}
-
-1. Set [](#opt-services.mautrix-signal.enable) to `true`. The service will use
-   SQLite by default.
-2. To create your configuration check the default configuration for
-   [](#opt-services.mautrix-signal.settings). To obtain the complete default
-   configuration, run
-   `nix-shell -p mautrix-signal --run "mautrix-signal -c default.yaml -e"`.
-
-::: {.warning}
-Mautrix-Signal allows for some options like `encryption.pickle_key`,
-`provisioning.shared_secret`, allow the value `generate` to be set.
-Since the configuration file is regenerated on every start of the
-service, the generated values would be discarded and might break your
-installation. Instead, set those values via
-[](#opt-services.mautrix-signal.environmentFile).
-:::
-
-## Migrating from an older configuration {#module-services-mautrix-signal-migrate-configuration}
-
-With Mautrix-Signal v0.7.0 the configuration has been rearranged. Mautrix-Signal
-performs an automatic configuration migration so your pre-0.7.0 configuration
-should just continue to work.
-
-In case you want to update your NixOS configuration, compare the migrated configuration
-at `/var/lib/mautrix-signal/config.yaml` with the default configuration
-(`nix-shell -p mautrix-signal --run "mautrix-signal -c example.yaml -e"`) and
-update your module configuration accordingly.
diff --git a/nixos/modules/services/matrix/mautrix-signal.nix b/nixos/modules/services/matrix/mautrix-signal.nix
deleted file mode 100644
index eca0ecdf1a9a..000000000000
--- a/nixos/modules/services/matrix/mautrix-signal.nix
+++ /dev/null
@@ -1,277 +0,0 @@
-{
-  lib,
-  config,
-  pkgs,
-  ...
-}:
-let
-  cfg = config.services.mautrix-signal;
-  dataDir = "/var/lib/mautrix-signal";
-  registrationFile = "${dataDir}/signal-registration.yaml";
-  settingsFile = "${dataDir}/config.yaml";
-  settingsFileUnsubstituted = settingsFormat.generate "mautrix-signal-config-unsubstituted.json" cfg.settings;
-  settingsFormat = pkgs.formats.json { };
-  appservicePort = 29328;
-
-  # to be used with a list of lib.mkIf values
-  optOneOf = lib.lists.findFirst (value: value.condition) (lib.mkIf false null);
-  mkDefaults = lib.mapAttrsRecursive (n: v: lib.mkDefault v);
-  defaultConfig = {
-    network = {
-      displayname_template = "{{or .ProfileName .PhoneNumber \"Unknown user\"}}";
-    };
-    bridge = {
-      command_prefix = "!signal";
-      relay.enabled = true;
-      permissions."*" = "relay";
-    };
-    database = {
-      type = "sqlite3";
-      uri = "file:${dataDir}/mautrix-signal.db?_txlock=immediate";
-    };
-    homeserver.address = "http://localhost:8448";
-    appservice = {
-      hostname = "[::]";
-      port = appservicePort;
-      id = "signal";
-      bot = {
-        username = "signalbot";
-        displayname = "Signal Bridge Bot";
-      };
-      as_token = "";
-      hs_token = "";
-      username_template = "signal_{{.}}";
-    };
-    double_puppet = {
-      servers = { };
-      secrets = { };
-    };
-    # By default, the following keys/secrets are set to `generate`. This would break when the service
-    # is restarted, since the previously generated configuration will be overwritten everytime.
-    # If encryption is enabled, it's recommended to set those keys via `environmentFile`.
-    encryption.pickle_key = "";
-    provisioning.shared_secret = "";
-    public_media.signing_key = "";
-    direct_media.server_key = "";
-    logging = {
-      min_level = "info";
-      writers = lib.singleton {
-        type = "stdout";
-        format = "pretty-colored";
-        time_format = " ";
-      };
-    };
-  };
-
-in
-{
-  options.services.mautrix-signal = {
-    enable = lib.mkEnableOption "mautrix-signal, a Matrix-Signal puppeting bridge";
-
-    package = lib.mkPackageOption pkgs "mautrix-signal" { };
-
-    settings = lib.mkOption {
-      apply = lib.recursiveUpdate defaultConfig;
-      type = settingsFormat.type;
-      default = defaultConfig;
-      description = ''
-        {file}`config.yaml` configuration as a Nix attribute set.
-        Configuration options should match those described in the example configuration.
-        Get an example configuration by executing `mautrix-signal -c example.yaml --generate-example-config`
-        Secret tokens should be specified using {option}`environmentFile`
-        instead of this world-readable attribute set.
-      '';
-      example = {
-        bridge = {
-          private_chat_portal_meta = true;
-          mute_only_on_create = false;
-          permissions = {
-            "example.com" = "user";
-          };
-        };
-        database = {
-          type = "postgres";
-          uri = "postgresql:///mautrix_signal?host=/run/postgresql";
-        };
-        homeserver = {
-          address = "http://[::1]:8008";
-          domain = "my-domain.tld";
-        };
-        appservice = {
-          id = "signal";
-          ephemeral_events = false;
-        };
-        matrix.message_status_events = true;
-        provisioning = {
-          shared_secret = "disable";
-        };
-        backfill.enabled = true;
-        encryption = {
-          allow = true;
-          default = true;
-          require = true;
-          pickle_key = "$ENCRYPTION_PICKLE_KEY";
-        };
-      };
-    };
-
-    environmentFile = lib.mkOption {
-      type = lib.types.nullOr lib.types.path;
-      default = null;
-      description = ''
-        File containing environment variables to be passed to the mautrix-signal service.
-        If an environment variable `MAUTRIX_SIGNAL_BRIDGE_LOGIN_SHARED_SECRET` is set,
-        then its value will be used in the configuration file for the option
-        `double_puppet.secrets` without leaking it to the store, using the configured
-        `homeserver.domain` as key.
-      '';
-    };
-
-    serviceDependencies = lib.mkOption {
-      type = with lib.types; listOf str;
-      default =
-        (lib.optional config.services.matrix-synapse.enable config.services.matrix-synapse.serviceUnit)
-        ++ (lib.optional config.services.matrix-conduit.enable "conduit.service");
-      defaultText = lib.literalExpression ''
-        (optional config.services.matrix-synapse.enable config.services.matrix-synapse.serviceUnit)
-        ++ (optional config.services.matrix-conduit.enable "conduit.service")
-      '';
-      description = ''
-        List of systemd units to require and wait for when starting the application service.
-      '';
-    };
-
-    registerToSynapse = lib.mkOption {
-      type = lib.types.bool;
-      default = config.services.matrix-synapse.enable;
-      defaultText = lib.literalExpression ''
-        config.services.matrix-synapse.enable
-      '';
-      description = ''
-        Whether to add the bridge's app service registration file to
-        `services.matrix-synapse.settings.app_service_config_files`.
-      '';
-    };
-  };
-
-  config = lib.mkIf cfg.enable {
-
-    users.users.mautrix-signal = {
-      isSystemUser = true;
-      group = "mautrix-signal";
-      home = dataDir;
-      description = "Mautrix-Signal bridge user";
-    };
-
-    users.groups.mautrix-signal = { };
-
-    services.matrix-synapse = lib.mkIf cfg.registerToSynapse {
-      settings.app_service_config_files = [ registrationFile ];
-    };
-    systemd.services.matrix-synapse = lib.mkIf cfg.registerToSynapse {
-      serviceConfig.SupplementaryGroups = [ "mautrix-signal" ];
-    };
-
-    # Note: this is defined here to avoid the docs depending on `config`
-    services.mautrix-signal.settings.homeserver = optOneOf (
-      with config.services;
-      [
-        (lib.mkIf matrix-synapse.enable (mkDefaults {
-          domain = matrix-synapse.settings.server_name;
-        }))
-        (lib.mkIf matrix-conduit.enable (mkDefaults {
-          domain = matrix-conduit.settings.global.server_name;
-          address = "http://localhost:${toString matrix-conduit.settings.global.port}";
-        }))
-      ]
-    );
-
-    systemd.services.mautrix-signal = {
-      description = "mautrix-signal, a Matrix-Signal puppeting bridge.";
-
-      wantedBy = [ "multi-user.target" ];
-      wants = [ "network-online.target" ] ++ cfg.serviceDependencies;
-      after = [ "network-online.target" ] ++ cfg.serviceDependencies;
-      # ffmpeg is required for conversion of voice messages
-      path = [ pkgs.ffmpeg-headless ];
-
-      preStart = ''
-        # substitute the settings file by environment variables
-        # in this case read from EnvironmentFile
-        test -f '${settingsFile}' && rm -f '${settingsFile}'
-        old_umask=$(umask)
-        umask 0177
-        ${pkgs.envsubst}/bin/envsubst \
-          -o '${settingsFile}' \
-          -i '${settingsFileUnsubstituted}'
-        umask $old_umask
-
-        # generate the appservice's registration file if absent
-        if [ ! -f '${registrationFile}' ]; then
-          ${cfg.package}/bin/mautrix-signal \
-            --generate-registration \
-            --config='${settingsFile}' \
-            --registration='${registrationFile}'
-        fi
-        chmod 640 ${registrationFile}
-
-        umask 0177
-        # 1. Overwrite registration tokens in config
-        # 2. If environment variable MAUTRIX_SIGNAL_BRIDGE_LOGIN_SHARED_SECRET
-        #    is set, set it as the login shared secret value for the configured
-        #    homeserver domain.
-        ${pkgs.yq}/bin/yq -s '.[0].appservice.as_token = .[1].as_token
-          | .[0].appservice.hs_token = .[1].hs_token
-          | .[0]
-          | if env.MAUTRIX_SIGNAL_BRIDGE_LOGIN_SHARED_SECRET then .double_puppet.secrets.[.homeserver.domain] = env.MAUTRIX_SIGNAL_BRIDGE_LOGIN_SHARED_SECRET else . end' \
-          '${settingsFile}' '${registrationFile}' > '${settingsFile}.tmp'
-        mv '${settingsFile}.tmp' '${settingsFile}'
-        umask $old_umask
-      '';
-
-      serviceConfig = {
-        User = "mautrix-signal";
-        Group = "mautrix-signal";
-        EnvironmentFile = cfg.environmentFile;
-        StateDirectory = baseNameOf dataDir;
-        WorkingDirectory = dataDir;
-        ExecStart = ''
-          ${cfg.package}/bin/mautrix-signal \
-          --config='${settingsFile}' \
-          --registration='${registrationFile}'
-        '';
-        LockPersonality = true;
-        NoNewPrivileges = true;
-        PrivateDevices = true;
-        PrivateTmp = true;
-        PrivateUsers = true;
-        ProtectClock = true;
-        ProtectControlGroups = true;
-        ProtectHome = true;
-        ProtectHostname = true;
-        ProtectKernelLogs = true;
-        ProtectKernelModules = true;
-        ProtectKernelTunables = true;
-        ProtectSystem = "strict";
-        Restart = "on-failure";
-        RestartSec = "30s";
-        RestrictRealtime = true;
-        RestrictSUIDSGID = true;
-        SystemCallArchitectures = "native";
-        SystemCallErrorNumber = "EPERM";
-        SystemCallFilter = [ "@system-service" ];
-        Type = "simple";
-        UMask = 27;
-      };
-      restartTriggers = [ settingsFileUnsubstituted ];
-    };
-  };
-  meta = {
-    buildDocsInSandbox = false;
-    doc = ./mautrix-signal.md;
-    maintainers = with lib.maintainers; [
-      pentane
-      frederictobiasc
-    ];
-  };
-}
diff --git a/nixos/modules/services/matrix/mautrix-telegram.nix b/nixos/modules/services/matrix/mautrix-telegram.nix
deleted file mode 100644
index efb966223136..000000000000
--- a/nixos/modules/services/matrix/mautrix-telegram.nix
+++ /dev/null
@@ -1,259 +0,0 @@
-{
-  config,
-  pkgs,
-  lib,
-  ...
-}:
-let
-  dataDir = "/var/lib/mautrix-telegram";
-  registrationFile = "${dataDir}/telegram-registration.yaml";
-  cfg = config.services.mautrix-telegram;
-  settingsFormat = pkgs.formats.json { };
-  settingsFileUnsubstituted = settingsFormat.generate "mautrix-telegram-config.json" cfg.settings;
-  settingsFile = "${dataDir}/config.json";
-
-in
-{
-  options = {
-    services.mautrix-telegram = {
-      enable = lib.mkEnableOption "Mautrix-Telegram, a Matrix-Telegram hybrid puppeting/relaybot bridge";
-
-      package = lib.mkPackageOption pkgs "mautrix-telegram" { };
-
-      settings = lib.mkOption rec {
-        apply = lib.recursiveUpdate default;
-        inherit (settingsFormat) type;
-        default = {
-          homeserver = {
-            software = "standard";
-          };
-
-          appservice = rec {
-            database = "sqlite:///${dataDir}/mautrix-telegram.db";
-            database_opts = { };
-            hostname = "0.0.0.0";
-            port = 8080;
-            address = "http://localhost:${toString port}";
-          };
-
-          bridge = {
-            permissions."*" = "relaybot";
-            relaybot.whitelist = [ ];
-            double_puppet_server_map = { };
-            login_shared_secret_map = { };
-          };
-
-          logging = {
-            version = 1;
-
-            formatters.precise.format = "[%(levelname)s@%(name)s] %(message)s";
-
-            handlers.console = {
-              class = "logging.StreamHandler";
-              formatter = "precise";
-            };
-
-            loggers = {
-              mau.level = "INFO";
-              telethon.level = "INFO";
-
-              # prevent tokens from leaking in the logs:
-              # https://github.com/tulir/mautrix-telegram/issues/351
-              aiohttp.level = "WARNING";
-            };
-
-            # log to console/systemd instead of file
-            root = {
-              level = "INFO";
-              handlers = [ "console" ];
-            };
-          };
-        };
-        example = lib.literalExpression ''
-          {
-            homeserver = {
-              address = "http://localhost:8008";
-              domain = "public-domain.tld";
-            };
-
-            appservice.public = {
-              prefix = "/public";
-              external = "https://public-appservice-address/public";
-            };
-
-            bridge.permissions = {
-              "example.com" = "full";
-              "@admin:example.com" = "admin";
-            };
-            telegram = {
-              connection.use_ipv6 = true;
-            };
-          }
-        '';
-        description = ''
-          {file}`config.yaml` configuration as a Nix attribute set.
-          Configuration options should match those described in
-          [example-config.yaml](https://github.com/mautrix/telegram/blob/master/mautrix_telegram/example-config.yaml).
-
-          Secret tokens should be specified using {option}`environmentFile`
-          instead of this world-readable attribute set.
-        '';
-      };
-
-      environmentFile = lib.mkOption {
-        type = lib.types.nullOr lib.types.path;
-        default = null;
-        description = ''
-          File containing environment variables to be passed to the mautrix-telegram service,
-          in which secret tokens can be specified securely by defining values for e.g.
-          `MAUTRIX_TELEGRAM_APPSERVICE_AS_TOKEN`,
-          `MAUTRIX_TELEGRAM_APPSERVICE_HS_TOKEN`,
-          `MAUTRIX_TELEGRAM_TELEGRAM_API_ID`,
-          `MAUTRIX_TELEGRAM_TELEGRAM_API_HASH` and optionally
-          `MAUTRIX_TELEGRAM_TELEGRAM_BOT_TOKEN`.
-
-          These environment variables can also be used to set other options by
-          replacing hierarchy levels by `.`, converting the name to uppercase
-          and prepending `MAUTRIX_TELEGRAM_`.
-          For example, the first value above maps to
-          {option}`settings.appservice.as_token`.
-
-          The environment variable values can be prefixed with `json::` to have
-          them be parsed as JSON. For example, `login_shared_secret_map` can be
-          set as follows:
-          `MAUTRIX_TELEGRAM_BRIDGE_LOGIN_SHARED_SECRET_MAP=json::{"example.com":"secret"}`.
-        '';
-      };
-
-      serviceDependencies = lib.mkOption {
-        type = with lib.types; listOf str;
-        default = lib.optional config.services.matrix-synapse.enable config.services.matrix-synapse.serviceUnit;
-        defaultText = lib.literalExpression ''
-          lib.optional config.services.matrix-synapse.enable config.services.matrix-synapse.serviceUnit
-        '';
-        description = ''
-          List of Systemd services to require and wait for when starting the application service.
-        '';
-      };
-
-      registerToSynapse = lib.mkOption {
-        type = lib.types.bool;
-        default = config.services.matrix-synapse.enable;
-        defaultText = lib.literalExpression "config.services.matrix-synapse.enable";
-        description = ''
-          Whether to add the bridge's app service registration file to
-          `services.matrix-synapse.settings.app_service_config_files`.
-        '';
-      };
-    };
-  };
-
-  config = lib.mkIf cfg.enable {
-
-    users.users.mautrix-telegram = {
-      isSystemUser = true;
-      group = "mautrix-telegram";
-      home = dataDir;
-      description = "Mautrix-Telegram bridge user";
-    };
-
-    users.groups.mautrix-telegram = { };
-
-    services.matrix-synapse = lib.mkIf cfg.registerToSynapse {
-      settings.app_service_config_files = [ registrationFile ];
-    };
-    systemd.services.matrix-synapse = lib.mkIf cfg.registerToSynapse {
-      serviceConfig.SupplementaryGroups = [ "mautrix-telegram" ];
-    };
-
-    systemd.services.mautrix-telegram = {
-      description = "Mautrix-Telegram, a Matrix-Telegram hybrid puppeting/relaybot bridge.";
-
-      wantedBy = [ "multi-user.target" ];
-      wants = [ "network-online.target" ] ++ cfg.serviceDependencies;
-      after = [ "network-online.target" ] ++ cfg.serviceDependencies;
-      path = [
-        pkgs.lottieconverter
-        pkgs.ffmpeg-headless
-      ];
-
-      # mautrix-telegram tries to generate a dotfile in the home directory of
-      # the running user if using a postgresql database:
-      #
-      #  File "python3.10/site-packages/asyncpg/connect_utils.py", line 257, in _dot_postgre>
-      #    return (pathlib.Path.home() / '.postgresql' / filename).resolve()
-      #  File "python3.10/pathlib.py", line 1000, in home
-      #    return cls("~").expanduser()
-      #  File "python3.10/pathlib.py", line 1440, in expanduser
-      #    raise RuntimeError("Could not determine home directory.")
-      # RuntimeError: Could not determine home directory.
-      environment.HOME = dataDir;
-
-      preStart = ''
-        # substitute the settings file by environment variables
-        # in this case read from EnvironmentFile
-        test -f '${settingsFile}' && rm -f '${settingsFile}'
-        old_umask=$(umask)
-        umask 0177
-        ${pkgs.envsubst}/bin/envsubst \
-          -o '${settingsFile}' \
-          -i '${settingsFileUnsubstituted}'
-        umask $old_umask
-
-        # generate the appservice's registration file if absent
-        if [ ! -f '${registrationFile}' ]; then
-          ${cfg.package}/bin/mautrix-telegram \
-            --generate-registration \
-            --config='${settingsFile}' \
-            --registration='${registrationFile}'
-        fi
-
-        old_umask=$(umask)
-        umask 0177
-        # 1. Overwrite registration tokens in config
-        #    is set, set it as the login shared secret value for the configured
-        #    homeserver domain.
-        ${pkgs.yq}/bin/yq -s '.[0].appservice.as_token = .[1].as_token
-          | .[0].appservice.hs_token = .[1].hs_token
-          | .[0]' \
-          '${settingsFile}' '${registrationFile}' > '${settingsFile}.tmp'
-        mv '${settingsFile}.tmp' '${settingsFile}'
-
-        umask $old_umask
-      ''
-      + lib.optionalString (cfg.package ? alembic) ''
-        # run automatic database init and migration scripts
-        ${cfg.package.alembic}/bin/alembic -x config='${settingsFile}' upgrade head
-      '';
-
-      serviceConfig = {
-        User = "mautrix-telegram";
-        Group = "mautrix-telegram";
-        Type = "simple";
-        Restart = "always";
-
-        ProtectSystem = "strict";
-        ProtectHome = true;
-        ProtectKernelTunables = true;
-        ProtectKernelModules = true;
-        ProtectControlGroups = true;
-
-        PrivateTmp = true;
-        WorkingDirectory = cfg.package; # necessary for the database migration scripts to be found
-        StateDirectory = baseNameOf dataDir;
-        UMask = "0027";
-        EnvironmentFile = cfg.environmentFile;
-
-        ExecStart = ''
-          ${cfg.package}/bin/mautrix-telegram \
-            --config='${settingsFile}'
-        '';
-      };
-    };
-  };
-
-  meta.maintainers = with lib.maintainers; [
-    euxane
-    vskilet
-  ];
-}
diff --git a/nixos/modules/services/matrix/mautrix-whatsapp.md b/nixos/modules/services/matrix/mautrix-whatsapp.md
deleted file mode 100644
index 7a589a372996..000000000000
--- a/nixos/modules/services/matrix/mautrix-whatsapp.md
+++ /dev/null
@@ -1,32 +0,0 @@
-# Mautrix-Whatsapp {#module-services-mautrix-whatsapp}
-
-[Mautrix-Whatsapp](https://github.com/mautrix/whatsapp) is a Matrix-Whatsapp puppeting bridge.
-
-## Configuration {#module-services-mautrix-whatsapp-configuration}
-
-1. Set [](#opt-services.mautrix-whatsapp.enable) to `true`. The service will use
-   SQLite by default.
-2. To create your configuration check the default configuration for
-   [](#opt-services.mautrix-whatsapp.settings). To obtain the complete default
-   configuration, run
-   `nix-shell -p mautrix-whatsapp --run "mautrix-whatsapp -c default.yaml -e"`.
-
-::: {.warning}
-Mautrix-Whatsapp allows for some options like `encryption.pickle_key`,
-`provisioning.shared_secret`, to allow the value `generate` to be set.
-Since the configuration file is regenerated on every start of the
-service, the generated values would be discarded and might break your
-installation. Instead, set those values via
-[](#opt-services.mautrix-whatsapp.environmentFile).
-:::
-
-## Migrating from an older configuration {#module-services-mautrix-whatsapp-migrate-configuration}
-
-With Mautrix-Whatsapp v0.11.0 the configuration has been rearranged. Mautrix-Whatsapp
-performs an automatic configuration migration so your pre-0.7.0 configuration
-should just continue to work.
-
-In case you want to update your NixOS configuration, compare the migrated configuration
-at `/var/lib/mautrix-whatsapp/config.yaml` with the default configuration
-(`nix-shell -p mautrix-whatsapp --run "mautrix-whatsapp -c example.yaml -e"`) and
-update your module configuration accordingly.
diff --git a/nixos/modules/services/matrix/mautrix-whatsapp.nix b/nixos/modules/services/matrix/mautrix-whatsapp.nix
deleted file mode 100644
index c1e6c83c5ebf..000000000000
--- a/nixos/modules/services/matrix/mautrix-whatsapp.nix
+++ /dev/null
@@ -1,279 +0,0 @@
-{
-  lib,
-  config,
-  pkgs,
-  ...
-}:
-let
-  cfg = config.services.mautrix-whatsapp;
-  dataDir = "/var/lib/mautrix-whatsapp";
-  registrationFile = "${dataDir}/whatsapp-registration.yaml";
-  settingsFile = "${dataDir}/config.yaml";
-  settingsFileUnsubstituted = settingsFormat.generate "mautrix-whatsapp-config-unsubstituted.json" cfg.settings;
-  settingsFormat = pkgs.formats.json { };
-  appservicePort = 29318;
-
-  # to be used with a list of lib.mkIf values
-  optOneOf = lib.lists.findFirst (value: value.condition) (lib.mkIf false null);
-  mkDefaults = lib.mapAttrsRecursive (n: v: lib.mkDefault v);
-  defaultConfig = {
-    network = {
-      displayname_template = "{{or .BusinessName .PushName .Phone}} (WA)";
-      identity_change_notices = true;
-      history_sync = {
-        request_full_sync = true;
-      };
-    };
-    bridge = {
-      command_prefix = "!wa";
-      relay.enabled = true;
-      permissions."*" = "relay";
-    };
-    database = {
-      type = "sqlite3-fk-wal";
-      uri = "file:${dataDir}/mautrix-whatsapp.db?_txlock=immediate";
-    };
-    homeserver.address = "http://localhost:8448";
-    appservice = {
-      hostname = "[::]";
-      port = appservicePort;
-      id = "whatsapp";
-      bot = {
-        username = "whatsappbot";
-        displayname = "WhatsApp Bridge Bot";
-      };
-      as_token = "";
-      hs_token = "";
-      username_template = "whatsapp_{{.}}";
-    };
-    double_puppet = {
-      servers = { };
-      secrets = { };
-    };
-    # By default, the following keys/secrets are set to `generate`. This would break when the service
-    # is restarted, since the previously generated configuration will be overwritten everytime.
-    # If encryption is enabled, it's recommended to set those keys via `environmentFile`.
-    encryption.pickle_key = "";
-    provisioning.shared_secret = "";
-    public_media.signing_key = "";
-    direct_media.server_key = "";
-    logging = {
-      min_level = "info";
-      writers = lib.singleton {
-        type = "stdout";
-        format = "pretty-colored";
-        time_format = " ";
-      };
-    };
-  };
-
-in
-{
-  options.services.mautrix-whatsapp = {
-    enable = lib.mkEnableOption "mautrix-whatsapp, a Matrix-WhatsApp puppeting bridge";
-
-    package = lib.mkPackageOption pkgs "mautrix-whatsapp" { };
-
-    settings = lib.mkOption {
-      apply = lib.recursiveUpdate defaultConfig;
-      type = settingsFormat.type;
-      default = defaultConfig;
-      description = ''
-        {file}`config.yaml` configuration as a Nix attribute set.
-        Configuration options should match those described in the example configuration.
-        Get an example configuration by executing `mautrix-whatsapp -c example.yaml --generate-example-config`
-        Secret tokens should be specified using {option}`environmentFile`
-        instead of this world-readable attribute set.
-      '';
-      example = {
-        bridge = {
-          private_chat_portal_meta = true;
-          mute_only_on_create = false;
-          permissions = {
-            "example.com" = "user";
-          };
-        };
-        database = {
-          type = "postgres";
-          uri = "postgresql:///mautrix_whatsapp?host=/run/postgresql";
-        };
-        homeserver = {
-          address = "http://[::1]:8008";
-          domain = "my-domain.tld";
-        };
-        appservice = {
-          id = "whatsapp";
-          ephemeral_events = false;
-        };
-        matrix.message_status_events = true;
-        provisioning = {
-          shared_secret = "disable";
-        };
-        backfill.enabled = true;
-        encryption = {
-          allow = true;
-          default = true;
-          require = true;
-          pickle_key = "$ENCRYPTION_PICKLE_KEY";
-        };
-      };
-    };
-
-    environmentFile = lib.mkOption {
-      type = lib.types.nullOr lib.types.path;
-      default = null;
-      description = ''
-        File containing environment variables to be passed to the mautrix-whatsapp service.
-        If an environment variable `MAUTRIX_WHATSAPP_BRIDGE_LOGIN_SHARED_SECRET` is set,
-        then its value will be used in the configuration file for the option
-        `double_puppet.secrets` without leaking it to the store, using the configured
-        `homeserver.domain` as key.
-      '';
-    };
-
-    serviceDependencies = lib.mkOption {
-      type = with lib.types; listOf str;
-      default =
-        lib.optional config.services.matrix-synapse.enable config.services.matrix-synapse.serviceUnit
-        ++ lib.optional config.services.matrix-conduit.enable "conduit.service";
-      defaultText = lib.literalExpression ''
-        optional config.services.matrix-synapse.enable config.services.matrix-synapse.serviceUnit
-        ++ optional config.services.matrix-conduit.enable "conduit.service"
-      '';
-      description = ''
-        List of systemd units to require and wait for when starting the application service.
-      '';
-    };
-
-    registerToSynapse = lib.mkOption {
-      type = lib.types.bool;
-      default = config.services.matrix-synapse.enable;
-      defaultText = lib.literalExpression "config.services.matrix-synapse.enable";
-      description = ''
-        Whether to add the bridge's app service registration file to
-        `services.matrix-synapse.settings.app_service_config_files`.
-      '';
-    };
-  };
-
-  config = lib.mkIf cfg.enable {
-
-    users.users.mautrix-whatsapp = {
-      isSystemUser = true;
-      group = "mautrix-whatsapp";
-      home = dataDir;
-      description = "Mautrix-WhatsApp bridge user";
-    };
-
-    users.groups.mautrix-whatsapp = { };
-
-    services.matrix-synapse = lib.mkIf cfg.registerToSynapse {
-      settings.app_service_config_files = [ registrationFile ];
-    };
-    systemd.services.matrix-synapse = lib.mkIf cfg.registerToSynapse {
-      serviceConfig.SupplementaryGroups = [ "mautrix-whatsapp" ];
-    };
-
-    # Note: this is defined here to avoid the docs depending on `config`
-    services.mautrix-whatsapp.settings.homeserver = optOneOf (
-      with config.services;
-      [
-        (lib.mkIf matrix-synapse.enable (mkDefaults {
-          domain = matrix-synapse.settings.server_name;
-        }))
-        (lib.mkIf matrix-conduit.enable (mkDefaults {
-          domain = matrix-conduit.settings.global.server_name;
-          address = "http://localhost:${toString matrix-conduit.settings.global.port}";
-        }))
-      ]
-    );
-
-    systemd.services.mautrix-whatsapp = {
-      description = "Mautrix-WhatsApp, a Matrix-WhatsApp puppeting bridge";
-
-      wantedBy = [ "multi-user.target" ];
-      wants = [ "network-online.target" ] ++ cfg.serviceDependencies;
-      after = [ "network-online.target" ] ++ cfg.serviceDependencies;
-      # ffmpeg is required for conversion of voice messages
-      path = [ pkgs.ffmpeg-headless ];
-
-      preStart = ''
-        # substitute the settings file by environment variables
-        # in this case read from EnvironmentFile
-        test -f '${settingsFile}' && rm -f '${settingsFile}'
-        old_umask=$(umask)
-        umask 0177
-        ${pkgs.envsubst}/bin/envsubst \
-          -o '${settingsFile}' \
-          -i '${settingsFileUnsubstituted}'
-        umask $old_umask
-
-        # generate the appservice's registration file if absent
-        if [ ! -f '${registrationFile}' ]; then
-          ${cfg.package}/bin/mautrix-whatsapp \
-            --generate-registration \
-            --config='${settingsFile}' \
-            --registration='${registrationFile}'
-        fi
-        chmod 640 ${registrationFile}
-
-        umask 0177
-        # 1. Overwrite registration tokens in config
-        # 2. If environment variable MAUTRIX_WHATSAPP_BRIDGE_LOGIN_SHARED_SECRET
-        #    is set, set it as the login shared secret value for the configured
-        #    homeserver domain.
-        ${pkgs.yq}/bin/yq -s '.[0].appservice.as_token = .[1].as_token
-          | .[0].appservice.hs_token = .[1].hs_token
-          | .[0]
-          | if env.MAUTRIX_WHATSAPP_BRIDGE_LOGIN_SHARED_SECRET then .double_puppet.secrets.[.homeserver.domain] = env.MAUTRIX_WHATSAPP_BRIDGE_LOGIN_SHARED_SECRET else . end' \
-          '${settingsFile}' '${registrationFile}' > '${settingsFile}.tmp'
-        mv '${settingsFile}.tmp' '${settingsFile}'
-        umask $old_umask
-      '';
-
-      serviceConfig = {
-        User = "mautrix-whatsapp";
-        Group = "mautrix-whatsapp";
-        EnvironmentFile = cfg.environmentFile;
-        StateDirectory = baseNameOf dataDir;
-        WorkingDirectory = dataDir;
-        ExecStart = ''
-          ${cfg.package}/bin/mautrix-whatsapp \
-          --config='${settingsFile}' \
-          --registration='${registrationFile}'
-        '';
-        LockPersonality = true;
-        NoNewPrivileges = true;
-        PrivateDevices = true;
-        PrivateTmp = true;
-        PrivateUsers = true;
-        ProtectClock = true;
-        ProtectControlGroups = true;
-        ProtectHome = true;
-        ProtectHostname = true;
-        ProtectKernelLogs = true;
-        ProtectKernelModules = true;
-        ProtectKernelTunables = true;
-        ProtectSystem = "strict";
-        Restart = "on-failure";
-        RestartSec = "30s";
-        RestrictRealtime = true;
-        RestrictSUIDSGID = true;
-        SystemCallArchitectures = "native";
-        SystemCallErrorNumber = "EPERM";
-        SystemCallFilter = [ "@system-service" ];
-        Type = "simple";
-        UMask = 27;
-      };
-      restartTriggers = [ settingsFileUnsubstituted ];
-    };
-  };
-  meta = {
-    buildDocsInSandbox = false;
-    doc = ./mautrix-whatsapp.md;
-    maintainers = with lib.maintainers; [
-      pentane
-      frederictobiasc
-    ];
-  };
-}
diff --git a/nixos/modules/services/matrix/mautrix/common.nix b/nixos/modules/services/matrix/mautrix/common.nix
new file mode 100644
index 000000000000..74cea0084071
--- /dev/null
+++ b/nixos/modules/services/matrix/mautrix/common.nix
@@ -0,0 +1,328 @@
+{ lib, pkgs }:
+let
+  logging = {
+    min_level = "info";
+    writers = [
+      {
+        type = "stdout";
+        format = "pretty-colored";
+        time_format = " ";
+      }
+    ];
+  };
+
+  daemonSandbox = {
+    LockPersonality = true;
+    PrivateDevices = true;
+    PrivateTmp = true;
+    PrivateUsers = true;
+    ProtectClock = true;
+    ProtectControlGroups = true;
+    ProtectHome = true;
+    ProtectHostname = true;
+    ProtectKernelLogs = true;
+    ProtectKernelModules = true;
+    ProtectKernelTunables = true;
+    ProtectSystem = "strict";
+    RestrictRealtime = true;
+    RestrictSUIDSGID = true;
+    SystemCallArchitectures = "native";
+    SystemCallErrorNumber = "EPERM";
+  };
+
+  synapseRegistration =
+    {
+      files,
+      groups ? [ ],
+      units ? [ ],
+    }:
+    {
+      services.matrix-synapse.settings.app_service_config_files = files;
+      systemd.services.matrix-synapse =
+        lib.optionalAttrs (groups != [ ]) {
+          serviceConfig.SupplementaryGroups = groups;
+        }
+        // lib.optionalAttrs (units != [ ]) {
+          wants = units;
+          after = units;
+        };
+    };
+
+  substitute =
+    template: destination:
+    lib.escapeShellArgs [
+      "${pkgs.envsubst}/bin/envsubst"
+      "-o"
+      destination
+      "-i"
+      template
+    ];
+
+  tokensFromRegistration = ''
+    .[0].appservice.as_token = .[1].as_token
+    | .[0].appservice.hs_token = .[1].hs_token
+    | .[0]
+  '';
+  tokensToRegistration = ''
+    .[1].as_token = .[0].appservice.as_token
+    | .[1].hs_token = .[0].appservice.hs_token
+    | .[1]
+  '';
+
+  mkBridgeV2 =
+    {
+      config,
+      name,
+      description,
+      botDisplayName,
+      port,
+      commandPrefix,
+      network,
+      databaseType ? "sqlite3-fk-wal",
+      appservice ? { },
+      extraPackages ? [ ],
+      extraAssertions ? [ ],
+      execCondition ? null,
+      separateRegistration ? false,
+      settingsExample ? null,
+      meta,
+    }:
+    let
+      unit = "mautrix-${name}";
+      cfg = config.services.${unit};
+      dataDir = "/var/lib/${unit}";
+      registrationFile = "${dataDir}/${name}-registration.yaml";
+      registrationUnit = "${unit}-registration.service";
+      settingsFile = "${dataDir}/config.yaml";
+      format = pkgs.formats.json { };
+      template = format.generate "${unit}-config-unsubstituted.json" cfg.settings;
+      executable = lib.getExe' cfg.package unit;
+      sharedSecret = "MAUTRIX_${lib.toUpper name}_BRIDGE_LOGIN_SHARED_SECRET";
+
+      defaults = {
+        inherit network logging;
+        bridge = {
+          command_prefix = commandPrefix;
+          relay.enabled = true;
+          permissions."*" = "relay";
+        };
+        database = {
+          type = databaseType;
+          uri = "file:${dataDir}/${unit}.db?_txlock=immediate";
+        };
+        homeserver.address = "http://localhost:8448";
+        appservice = {
+          hostname = "[::]";
+          inherit port;
+          id = name;
+          bot = {
+            username = "${name}bot";
+            displayname = botDisplayName;
+          };
+          as_token = "";
+          hs_token = "";
+          username_template = "${name}_{{.}}";
+        }
+        // appservice;
+        double_puppet = {
+          servers = { };
+          secrets = { };
+        };
+        # Do not generate keys that would be discarded when the unit restarts.
+        encryption.pickle_key = "";
+        provisioning.shared_secret = "";
+        public_media.signing_key = "";
+        direct_media.server_key = "";
+      };
+
+      defaultExample = {
+        bridge = {
+          private_chat_portal_meta = true;
+          mute_only_on_create = false;
+          permissions."example.com" = "user";
+        };
+        database = {
+          type = "postgres";
+          uri = "postgresql:///mautrix_${name}?host=/run/postgresql";
+        };
+        homeserver = {
+          address = "http://[::1]:8008";
+          domain = "my-domain.tld";
+        };
+        appservice = {
+          id = name;
+          ephemeral_events = false;
+        };
+        matrix.message_status_events = true;
+        provisioning.shared_secret = "disable";
+        backfill.enabled = true;
+        encryption = {
+          allow = true;
+          default = true;
+          require = true;
+          pickle_key = "$ENCRYPTION_PICKLE_KEY";
+        };
+      };
+
+      prepareConfig = ''
+        umask 0077
+        rm -f '${settingsFile}'
+        ${substitute template settingsFile}
+        if [ ! -f '${registrationFile}' ]; then
+          ${executable} --generate-registration \
+            --config='${settingsFile}' --registration='${registrationFile}'
+        fi
+        chmod 640 '${registrationFile}'
+
+        ${pkgs.yq}/bin/yq -s --arg secretName '${sharedSecret}' '
+          ${tokensFromRegistration}
+          | if env[$secretName] then .double_puppet.secrets[.homeserver.domain] = env[$secretName] else . end
+        ' '${settingsFile}' '${registrationFile}' > '${settingsFile}.tmp'
+        mv '${settingsFile}.tmp' '${settingsFile}'
+      '';
+
+      serviceAccount = {
+        User = unit;
+        Group = unit;
+        EnvironmentFile = cfg.environmentFile;
+        StateDirectory = unit;
+        WorkingDirectory = dataDir;
+      };
+
+      sandbox = daemonSandbox // {
+        NoNewPrivileges = true;
+        SystemCallFilter = [ "@system-service" ];
+        UMask = 27;
+      };
+    in
+    {
+      options.services.${unit} = {
+        enable = lib.mkEnableOption description;
+        package = lib.mkPackageOption pkgs unit { };
+
+        settings = lib.mkOption {
+          type = format.type;
+          default = defaults;
+          apply = lib.recursiveUpdate defaults;
+          description = ''
+            {file}`config.yaml` configuration as a Nix attribute set.
+            Run `${unit} -c example.yaml --generate-example-config` to generate
+            an example. Use {option}`environmentFile` for secrets.
+          '';
+          example = if settingsExample != null then settingsExample else defaultExample;
+        };
+
+        environmentFile = lib.mkOption {
+          type = lib.types.nullOr lib.types.path;
+          default = null;
+          description = ''
+            File containing environment assignments for the bridge.
+            `${sharedSecret}` sets the double-puppeting secret for the configured
+            homeserver domain without putting it in the Nix store.
+          '';
+        };
+
+        serviceDependencies = lib.mkOption {
+          type = lib.types.listOf lib.types.str;
+          default =
+            lib.optional config.services.matrix-synapse.enable config.services.matrix-synapse.serviceUnit
+            ++ lib.optional config.services.matrix-conduit.enable "conduit.service";
+          defaultText = lib.literalMD "The enabled local Synapse or Conduit service.";
+          description = "Systemd units to want and wait for before starting the bridge.";
+        };
+
+        registerToSynapse = lib.mkOption {
+          type = lib.types.bool;
+          default = config.services.matrix-synapse.enable;
+          defaultText = lib.literalExpression "config.services.matrix-synapse.enable";
+          description = "Whether to add the bridge's registration to the local Synapse configuration.";
+        };
+      };
+
+      config = lib.mkIf cfg.enable (
+        lib.mkMerge [
+          (lib.mkIf cfg.registerToSynapse (synapseRegistration {
+            files = [ registrationFile ];
+            groups = [ unit ];
+            units = lib.optional separateRegistration registrationUnit;
+          }))
+          {
+            assertions = extraAssertions;
+            users.users.${unit} = {
+              isSystemUser = true;
+              group = unit;
+              home = dataDir;
+              description = "${botDisplayName} user";
+            };
+            users.groups.${unit} = { };
+
+            services.${unit}.settings.homeserver =
+              if config.services.matrix-synapse.enable then
+                { domain = lib.mkDefault config.services.matrix-synapse.settings.server_name; }
+              else
+                lib.optionalAttrs config.services.matrix-conduit.enable {
+                  domain = lib.mkDefault config.services.matrix-conduit.settings.global.server_name;
+                  address = lib.mkDefault "http://localhost:${toString config.services.matrix-conduit.settings.global.port}";
+                };
+
+            systemd.services.${unit} = {
+              inherit description;
+              wantedBy = [ "multi-user.target" ];
+              requires = lib.optional separateRegistration registrationUnit;
+              wants = [ "network-online.target" ] ++ cfg.serviceDependencies;
+              after = [
+                "network-online.target"
+              ]
+              ++ lib.optional separateRegistration registrationUnit
+              ++ cfg.serviceDependencies;
+              path = [ pkgs.ffmpeg-headless ] ++ extraPackages;
+              preStart = lib.mkIf (!separateRegistration) prepareConfig;
+              restartTriggers = [ template ];
+              serviceConfig =
+                sandbox
+                // serviceAccount
+                // {
+                  Type = "simple";
+                  Restart = "on-failure";
+                  RestartSec = "30s";
+                  ExecCondition = lib.mkIf (execCondition != null) execCondition;
+                  ExecStart = lib.escapeShellArgs [
+                    executable
+                    "--config=${settingsFile}"
+                    "--registration=${registrationFile}"
+                  ];
+                };
+            };
+          }
+          (lib.mkIf separateRegistration {
+            systemd.services."${unit}-registration" = {
+              description = "Prepare ${description} registration";
+              script = prepareConfig;
+              restartTriggers = [ template ];
+              serviceConfig =
+                sandbox
+                // serviceAccount
+                // {
+                  Type = "oneshot";
+                  RemainAfterExit = true;
+                  ExecCondition = lib.mkIf (execCondition != null) execCondition;
+                };
+            };
+          })
+        ]
+      );
+
+      inherit meta;
+    };
+in
+{
+  inherit
+    logging
+    daemonSandbox
+    synapseRegistration
+    substitute
+    tokensFromRegistration
+    tokensToRegistration
+    mkBridgeV2
+    ;
+}
diff --git a/nixos/modules/services/matrix/mautrix/discord.md b/nixos/modules/services/matrix/mautrix/discord.md
new file mode 100644
index 000000000000..ef356f600da7
--- /dev/null
+++ b/nixos/modules/services/matrix/mautrix/discord.md
@@ -0,0 +1,156 @@
+# Mautrix-Discord {#module-services-mautrix-discord}
+
+*Source:* {file}`modules/services/matrix/mautrix-discord`
+
+*Upstream documentation:* <https://docs.mau.fi/bridges/go/discord/index.html>
+
+[Mautrix-Discord](https://github.com/mautrix/discord) is a Matrix-Discord bridge.
+
+## Basic Usage {#module-services-mautrix-discord-basic-usage}
+
+The common setup is to enable the bridge, point it at your homeserver, and set the permissions you want to allow:
+
+1. Set `services.mautrix-discord.enable` to `true`.
+2. Set `services.mautrix-discord.settings.homeserver.address` and `services.mautrix-discord.settings.homeserver.domain`.
+3. Override `services.mautrix-discord.settings.bridge.permissions` if the default relay permissions do not fit your deployment.
+
+The module provides sensible defaults for the appservice listener, registration tokens, and relay permissions.
+
+### Basic Example {#module-services-mautrix-discord-basic-example}
+
+```nix
+{
+  services.mautrix-discord = {
+    enable = true;
+    registerToSynapse = true;
+    settings = {
+      homeserver = {
+        address = "http://localhost:8008";
+        domain = "example.com";
+      };
+      bridge.permissions = {
+        "example.com" = "user";
+        "@admin:example.com" = "admin";
+      };
+    };
+  };
+}
+```
+
+### Server Defaults {#module-services-mautrix-discord-server-defaults}
+
+By default, the bridge listens on `http://localhost:29334` and generates its appservice tokens automatically.
+
+## Authentication {#module-services-mautrix-discord-authentication}
+
+If you want to store the bridge database outside the default SQLite file, set `settings.appservice.database` to use PostgreSQL instead of SQLite:
+
+```nix
+{
+  services.mautrix-discord.settings.appservice.database = {
+    type = "postgres";
+    uri = "postgresql:///mautrix-discord?host=/run/postgresql";
+  };
+}
+```
+
+If the connection needs a password, combine it with `services.mautrix-discord.environmentFile`:
+
+```nix
+{
+  services.mautrix-discord = {
+    environmentFile = "/run/secrets/mautrix-discord-env";
+    settings.appservice.database.uri = "postgresql://mautrix:$DB_PASSWORD@localhost/mautrix-discord";
+  };
+}
+```
+
+Use `services.mautrix-discord.environmentFile` for any secret you do not want in the Nix store.
+This includes database passwords, shared secrets, and similar values.
+
+Example:
+
+```nix
+{
+  services.mautrix-discord = {
+    environmentFile = "/run/secrets/mautrix-discord-env";
+    settings.bridge.login_shared_secret_map = {
+      "example.com" = "$SHARED_SECRET";
+    };
+  };
+}
+```
+
+## Bridge Setup {#module-services-mautrix-discord-setup}
+
+After the service starts, open a chat with `@discordbot:example.com`, send `login`, and follow the instructions to link your Discord account.
+
+For more detail, see the [Mautrix-Discord documentation](https://docs.mau.fi/bridges/go/discord/index.html).
+
+## Advanced Configuration {#module-services-mautrix-discord-advanced}
+
+The upstream default configuration is available at [example-config.yaml](https://github.com/mautrix/discord/blob/main/example-config.yaml). To print the generated default configuration from the package, run:
+
+```bash
+nix-shell -p mautrix-discord --run "mautrix-discord -e"
+```
+
+### Encryption {#module-services-mautrix-discord-encryption}
+
+```nix
+{
+  services.mautrix-discord.settings.bridge.encryption = {
+    allow = true;
+    default = true;
+    require = false;
+  };
+}
+```
+
+Encryption needs additional bridge-side setup. See the [bridge encryption documentation](https://docs.mau.fi/bridges/general/end-to-bridge-encryption.html) for details.
+
+### Backfill {#module-services-mautrix-discord-backfill}
+
+```nix
+{
+  services.mautrix-discord.settings.bridge.backfill.forward_limits.initial = {
+    dm = 50;
+    channel = 50;
+    thread = 50;
+  };
+}
+```
+
+### Double Puppeting {#module-services-mautrix-discord-double-puppet}
+
+```nix
+{
+  services.mautrix-discord = {
+    environmentFile = "/run/secrets/mautrix-discord-env";
+    settings.bridge.login_shared_secret_map = {
+      "example.com" = "$SHARED_SECRET";
+    };
+  };
+}
+```
+where  `/run/secrets/mautrix-discord-env` contains
+```
+SHARED_SECRET=aProtectedSecret
+```
+
+## Synapse Integration {#module-services-mautrix-discord-synapse}
+
+When `services.mautrix-discord.registerToSynapse` is `true`, the bridge writes its registration file automatically and Synapse picks it up.
+
+If Synapse is enabled, this option defaults to `true`.
+
+## Troubleshooting {#module-services-mautrix-discord-troubleshooting}
+
+- View logs with `journalctl -u mautrix-discord.service -f`.
+- Check `systemctl status mautrix-discord` if the bridge does not start.
+- Verify the homeserver can reach the configured appservice address.
+- Ensure the registration file exists and Synapse can read it.
+
+For more help, see the
+[Mautrix-Discord documentation](https://docs.mau.fi/bridges/go/discord/index.html)
+or the support room at [#discord:maunium.net](https://matrix.to/#/#discord:maunium.net).
diff --git a/nixos/modules/services/matrix/mautrix/discord.nix b/nixos/modules/services/matrix/mautrix/discord.nix
new file mode 100644
index 000000000000..b68cf2079a6f
--- /dev/null
+++ b/nixos/modules/services/matrix/mautrix/discord.nix
@@ -0,0 +1,295 @@
+{
+  lib,
+  config,
+  pkgs,
+  ...
+}:
+let
+  common = import ./common.nix { inherit lib pkgs; };
+  defaultDataDir = "/var/lib/mautrix-discord";
+  cfg = config.services.mautrix-discord;
+  dataDir = cfg.dataDir;
+  format = pkgs.formats.yaml { };
+  serviceDependencies = [
+    "mautrix-discord-registration.service"
+  ]
+  ++ (lib.lists.optional config.services.matrix-synapse.enable config.services.matrix-synapse.serviceUnit)
+  ++ (lib.lists.optional config.services.matrix-conduit.enable "matrix-conduit.service")
+  ++ (lib.lists.optional config.services.dendrite.enable "dendrite.service");
+
+  registrationFile = "${dataDir}/discord-registration.yaml";
+  synapseRegistration = common.synapseRegistration {
+    files = [ registrationFile ];
+    groups = [ "mautrix-discord" ];
+    units = [ "mautrix-discord-registration.service" ];
+  };
+
+  settingsFile = "${dataDir}/config.yaml";
+  settingsFileUnformatted = format.generate "discord-config-unsubstituted.yaml" cfg.settings;
+  default_token = "This value is generated when generating the registration";
+  settingsDefault = {
+    homeserver = {
+      address = "";
+      domain = "";
+    };
+
+    appservice = {
+      address = "http://localhost:29334";
+      hostname = "0.0.0.0";
+      port = 29334;
+      database = {
+        type = "sqlite3";
+        uri = "file:${defaultDataDir}/mautrix-discord.db?_txlock=immediate";
+      };
+      id = "discord";
+      bot = {
+        username = "discordbot";
+        displayname = "Discord bridge bot";
+        avatar = "mxc://maunium.net/nIdEykemnwdisvHbpxflpDlC";
+      };
+      as_token = default_token;
+      hs_token = default_token;
+    };
+
+    bridge.permissions."*" = "relay";
+
+    inherit (common) logging;
+  };
+in
+{
+  options = {
+    services.mautrix-discord = {
+      enable = lib.mkEnableOption "Mautrix-Discord, a Matrix-Discord puppeting/relay-bot bridge";
+
+      package = lib.mkPackageOption pkgs "mautrix-discord" { };
+
+      settings = lib.mkOption {
+        apply = lib.recursiveUpdate settingsDefault;
+        type = format.type;
+        default = settingsDefault;
+        example = lib.literalExpression ''
+          {
+            homeserver = {
+              address = "http://localhost:8008";
+              domain = "example.com";
+            };
+
+            bridge.permissions = {
+              "example.com" = "user";
+              "@admin:example.com" = "admin";
+            };
+          }
+        '';
+        description = ''
+          {file}`config.yaml` configuration as a Nix attribute set.
+
+          Configuration options should match those described in
+          [example-config.yaml](https://github.com/mautrix/discord/blob/main/example-config.yaml).
+
+          Secret tokens should be specified using {option}`environmentFile`
+          instead of this world-readable attribute set.
+        '';
+      };
+
+      registerToSynapse = lib.mkOption {
+        type = lib.types.bool;
+        default = config.services.matrix-synapse.enable;
+        defaultText = lib.literalExpression "config.services.matrix-synapse.enable";
+        description = ''
+          Whether to add the bridge's app service registration file to
+          `services.matrix-synapse.settings.app_service_config_files`.
+        '';
+      };
+
+      dataDir = lib.mkOption {
+        type = lib.types.path;
+        default = defaultDataDir;
+        defaultText = defaultDataDir;
+        description = "Directory to store the bridge's data.";
+      };
+
+      # TODO: Get upstream to add an environment File option. Refer to https://github.com/NixOS/nixpkgs/pull/404871#issuecomment-2895663652 and https://github.com/mautrix/discord/issues/187
+      environmentFile = lib.mkOption {
+        type = lib.types.nullOr lib.types.path;
+        default = null;
+        description = ''
+          File containing environment variables for secret substitution.
+          Variables in the config like `$VARIABLE` will be replaced.
+        '';
+      };
+
+    };
+  };
+  config = lib.mkIf cfg.enable {
+
+    assertions = [
+      {
+        assertion =
+          cfg.settings.homeserver.address or "" != "" && cfg.settings.homeserver.domain or "" != "";
+        message = "services.mautrix-discord.settings.homeserver.{address,domain} must be set.";
+      }
+    ];
+
+    users.users.mautrix-discord = {
+      isSystemUser = true;
+      group = "mautrix-discord";
+      home = dataDir;
+      description = "Mautrix-Discord bridge user";
+    };
+
+    users.groups.mautrix-discord = { };
+
+    services.matrix-synapse = lib.mkIf cfg.registerToSynapse synapseRegistration.services.matrix-synapse;
+
+    systemd.tmpfiles.rules = [
+      "d ${cfg.dataDir} 770 mautrix-discord mautrix-discord -"
+    ];
+
+    systemd.services = {
+      matrix-synapse = lib.mkIf cfg.registerToSynapse synapseRegistration.systemd.services.matrix-synapse;
+
+      mautrix-discord-registration = {
+        description = "Mautrix-Discord registration generation service";
+
+        wantedBy = lib.mkIf cfg.registerToSynapse [ "multi-user.target" ];
+        before = lib.mkIf cfg.registerToSynapse [ "matrix-synapse.service" ];
+
+        path = [
+          pkgs.yq
+          cfg.package
+        ];
+
+        script = ''
+          # substitute the settings file by environment variables
+          # in this case read from EnvironmentFile
+          rm -f '${settingsFile}'
+          old_umask=$(umask)
+          umask 0177
+
+          ${common.substitute settingsFileUnformatted settingsFile}
+
+          # Check if config has tokens or uses defaults
+          as_token=$(yq -r '.appservice.as_token' '${settingsFile}')
+          hs_token=$(yq -r '.appservice.hs_token' '${settingsFile}')
+          config_has_tokens=$([[ "$as_token" != "${default_token}" && "$as_token" != "null" && "$hs_token" != "${default_token}" && "$hs_token" != "null" ]] && echo "true" || echo "false")
+
+          if [[ -f '${registrationFile}' ]]; then
+            registration_exists="true"
+          else
+            registration_exists="false"
+          fi
+
+          echo "Config has tokens: $config_has_tokens, Registration exists: $registration_exists"
+
+          # If config has default tokens but registration exists, restore tokens from registration
+          if [[ $config_has_tokens == "false" && $registration_exists == "true" ]]; then
+            echo "Restoring tokens from existing registration"
+            yq -sY '${common.tokensFromRegistration}' \
+              '${settingsFile}' '${registrationFile}' > '${settingsFile}.tmp'
+            mv '${settingsFile}.tmp' '${settingsFile}'
+          fi
+
+          # If config has default tokens and no registration exists, generate new tokens
+          if [[ $config_has_tokens == "false" && $registration_exists == "false" ]]; then
+            echo "Generating new tokens for first-time setup"
+            # Generate random tokens (64 character alphanumeric strings)
+            new_as_token=$(LC_ALL=C tr -dc 'A-Za-z0-9' < /dev/urandom | head -c 64)
+            new_hs_token=$(LC_ALL=C tr -dc 'A-Za-z0-9' < /dev/urandom | head -c 64)
+
+            # Save generated tokens to config
+            yq -Y ".appservice.as_token = \"$new_as_token\" | .appservice.hs_token = \"$new_hs_token\"" \
+              '${settingsFile}' > '${settingsFile}.tmp'
+            mv '${settingsFile}.tmp' '${settingsFile}'
+
+            # Verify tokens were replaced
+            if [[ $(yq -r '.appservice.as_token' '${settingsFile}') == "${default_token}" ]]; then
+              echo "ERROR: Failed to replace default tokens"
+              exit 1
+            fi
+            echo "Successfully generated and saved new tokens"
+          fi
+
+          # Generate registration file with tokens from config
+          cp '${settingsFile}' '${settingsFile}.tmp'
+          echo "Generating registration file"
+          mautrix-discord --generate-registration --config='${settingsFile}.tmp' --registration='${registrationFile}'
+          rm '${settingsFile}.tmp'
+
+          # Ensure registration file has the same tokens as config (mautrix-discord may regenerate them)
+          yq -sY '${common.tokensToRegistration}' \
+            '${settingsFile}' '${registrationFile}' > '${registrationFile}.tmp'
+          mv '${registrationFile}.tmp' '${registrationFile}'
+
+          # Application services should not be rate limited by default.
+          yq -Y '.rate_limited = false' '${registrationFile}' > '${registrationFile}.tmp'
+          mv '${registrationFile}.tmp' '${registrationFile}'
+
+          umask $old_umask
+          chmod 640 '${registrationFile}'
+        '';
+
+        serviceConfig = {
+          Type = "oneshot";
+          RemainAfterExit = true;
+          UMask = "027";
+
+          User = "mautrix-discord";
+          Group = "mautrix-discord";
+
+          SystemCallFilter = [ "@system-service" ];
+
+          ProtectSystem = "strict";
+          ProtectHome = true;
+
+          ReadWritePaths = [ dataDir ];
+          StateDirectory = "mautrix-discord";
+          EnvironmentFile = cfg.environmentFile;
+        };
+
+        restartTriggers = [ settingsFileUnformatted ];
+      };
+
+      mautrix-discord = {
+        description = "Mautrix-Discord, a Matrix-Discord puppeting/relaybot bridge";
+
+        wantedBy = [ "multi-user.target" ];
+        wants = [ "network-online.target" ] ++ serviceDependencies;
+        after = [ "network-online.target" ] ++ serviceDependencies;
+        path = [
+          pkgs.lottieconverter
+          pkgs.ffmpeg-headless
+        ];
+
+        serviceConfig = common.daemonSandbox // {
+          Type = "simple";
+          User = "mautrix-discord";
+          Group = "mautrix-discord";
+          Restart = "on-failure";
+          RestartSec = 30;
+          WorkingDirectory = dataDir;
+          ExecStart = ''
+            ${lib.getExe cfg.package} \
+              --config='${settingsFile}'
+          '';
+          EnvironmentFile = cfg.environmentFile;
+
+          UMask = "027";
+
+          SystemCallFilter = "@system-service";
+          ReadWritePaths = [ cfg.dataDir ];
+        };
+
+        restartTriggers = [ settingsFileUnformatted ];
+      };
+    };
+
+  };
+
+  meta = {
+    maintainers = with lib.maintainers; [
+      eymeric
+      mistyttm
+    ];
+    doc = ./discord.md;
+  };
+}
diff --git a/nixos/modules/services/matrix/mautrix/meta.nix b/nixos/modules/services/matrix/mautrix/meta.nix
new file mode 100644
index 000000000000..c6d757362bc6
--- /dev/null
+++ b/nixos/modules/services/matrix/mautrix/meta.nix
@@ -0,0 +1,582 @@
+{
+  config,
+  pkgs,
+  lib,
+  ...
+}:
+
+let
+  common = import ./common.nix { inherit lib pkgs; };
+  settingsFormat = pkgs.formats.yaml { };
+
+  upperConfig = config;
+  cfg = config.services.mautrix-meta;
+  upperCfg = cfg;
+
+  fullDataDir = cfg: "/var/lib/${cfg.dataDir}";
+
+  settingsFile = cfg: "${fullDataDir cfg}/config.yaml";
+  settingsFileUnsubstituted = cfg: settingsFormat.generate "mautrix-meta-config.yaml" cfg.settings;
+
+  metaName = name: "mautrix-meta-${name}";
+  packageName = network: if network == "instagram" then "mautrix-instagram" else "mautrix-meta";
+
+  enabledInstances = lib.filterAttrs (
+    name: config: config.enable
+  ) config.services.mautrix-meta.instances;
+  registerToSynapseInstances = lib.filterAttrs (
+    name: config: config.enable && config.registerToSynapse
+  ) config.services.mautrix-meta.instances;
+  synapseRegistration = common.synapseRegistration {
+    files = map (instance: instance.registrationFile) (lib.attrValues registerToSynapseInstances);
+    units = map (instance: instance.registrationServiceUnit) (
+      lib.attrValues registerToSynapseInstances
+    );
+  };
+in
+{
+  options = {
+    services.mautrix-meta = {
+
+      package = lib.mkPackageOption pkgs "mautrix-meta" { };
+
+      instances = lib.mkOption {
+        type = lib.types.attrsOf (
+          lib.types.submodule (
+            { config, name, ... }:
+            {
+
+              options = {
+
+                enable = lib.mkEnableOption "Mautrix-Meta, a Matrix <-> Facebook and Matrix <-> Instagram hybrid puppeting/relaybot bridge";
+
+                dataDir = lib.mkOption {
+                  type = lib.types.str;
+                  default = metaName name;
+                  description = ''
+                    Path to the directory with database, registration, and other data for the bridge service.
+                    This path is relative to `/var/lib`, it cannot start with `../` (it cannot be outside of `/var/lib`).
+                  '';
+                };
+
+                registrationFile = lib.mkOption {
+                  type = lib.types.path;
+                  readOnly = true;
+                  description = ''
+                    Path to the yaml registration file of the appservice.
+                  '';
+                };
+
+                registerToSynapse = lib.mkOption {
+                  type = lib.types.bool;
+                  default = true;
+                  description = ''
+                    Whether to add registration file to `services.matrix-synapse.settings.app_service_config_files` and
+                    make Synapse wait for registration service.
+                  '';
+                };
+
+                settings = lib.mkOption rec {
+                  apply = lib.recursiveUpdate default;
+                  inherit (settingsFormat) type;
+                  default = {
+                    homeserver = {
+                      software = "standard";
+
+                      domain = "";
+                      address = "";
+                    };
+
+                    appservice = {
+                      id = "";
+
+                      bot = {
+                        username = "";
+                      };
+
+                      hostname = "localhost";
+                      port = 29319;
+                      address = "http://${config.settings.appservice.hostname}:${toString config.settings.appservice.port}";
+                    };
+
+                    bridge = {
+                      permissions = { };
+                    };
+
+                    database = {
+                      type = "sqlite3-fk-wal";
+                      uri = "file:${fullDataDir config}/mautrix-meta.db?_txlock=immediate";
+                    };
+
+                    # Enable encryption by default to make the bridge more secure
+                    encryption = {
+                      allow = true;
+                      default = true;
+                      require = true;
+
+                      # Recommended options from mautrix documentation
+                      # for additional security.
+                      delete_keys = {
+                        dont_store_outbound = true;
+                        ratchet_on_decrypt = true;
+                        delete_fully_used_on_decrypt = true;
+                        delete_prev_on_new_session = true;
+                        delete_on_device_delete = true;
+                        periodically_delete_expired = true;
+                        delete_outdated_inbound = true;
+                      };
+
+                      # TODO: This effectively disables encryption. But this is the value provided when a <0.4 config is migrated. Changing it will corrupt the database.
+                      # https://github.com/mautrix/meta/blob/f5440b05aac125b4c95b1af85635a717cbc6dd0e/cmd/mautrix-meta/legacymigrate.go#L24
+                      # If you wish to encrypt the local database you should set this to an environment variable substitution and reset the bridge or somehow migrate the DB.
+                      pickle_key = "mautrix.bridge.e2ee";
+
+                      verification_levels = {
+                        receive = "cross-signed-tofu";
+                        send = "cross-signed-tofu";
+                        share = "cross-signed-tofu";
+                      };
+                    };
+
+                    inherit (common) logging;
+
+                    network = {
+                      mode = "";
+                    };
+                  };
+                  defaultText = ''
+                    {
+                      homeserver = {
+                        software = "standard";
+                        address = "https://''${config.settings.homeserver.domain}";
+                      };
+
+                      appservice = {
+                        database = {
+                          type = "sqlite3-fk-wal";
+                          uri = "file:''${fullDataDir config}/mautrix-meta.db?_txlock=immediate";
+                        };
+
+                        hostname = "localhost";
+                        port = 29319;
+                        address = "http://''${config.settings.appservice.hostname}:''${toString config.settings.appservice.port}";
+                      };
+
+                      bridge = {
+                        # Require encryption by default to make the bridge more secure
+                        encryption = {
+                          allow = true;
+                          default = true;
+                          require = true;
+
+                          # Recommended options from mautrix documentation
+                          # for optimal security.
+                          delete_keys = {
+                            dont_store_outbound = true;
+                            ratchet_on_decrypt = true;
+                            delete_fully_used_on_decrypt = true;
+                            delete_prev_on_new_session = true;
+                            delete_on_device_delete = true;
+                            periodically_delete_expired = true;
+                            delete_outdated_inbound = true;
+                          };
+
+                          verification_levels = {
+                            receive = "cross-signed-tofu";
+                            send = "cross-signed-tofu";
+                            share = "cross-signed-tofu";
+                          };
+                        };
+                      };
+
+                      logging = {
+                        min_level = "info";
+                        writers = lib.singleton {
+                          type = "stdout";
+                          format = "pretty-colored";
+                          time_format = " ";
+                        };
+                      };
+                    };
+                  '';
+                  description = ''
+                    {file}`config.yaml` configuration as a Nix attribute set.
+                    Configuration options should match those described in the example configuration.
+                    Get an example configuration by executing one of those commands
+                      - `mautrix-meta -c example.yaml --generate-example-config`
+                      - `mautrix-instagram -c example.yaml --generate-example-config`
+
+                    Secret tokens should be specified using {option}`environmentFile`
+                    instead
+                  '';
+                };
+
+                environmentFile = lib.mkOption {
+                  type = lib.types.nullOr lib.types.path;
+                  default = null;
+                  description = ''
+                    File containing environment variables to substitute when copying the configuration
+                    out of Nix store to the `services.mautrix-meta.dataDir`.
+
+                    Can be used for storing the secrets without making them available in the Nix store.
+
+                    For example, you can set `services.mautrix-meta.settings.appservice.as_token = "$MAUTRIX_META_APPSERVICE_AS_TOKEN"`
+                    and then specify `MAUTRIX_META_APPSERVICE_AS_TOKEN="{token}"` in the environment file.
+                    This value will get substituted into the configuration file as as token.
+                  '';
+                };
+
+                serviceDependencies = lib.mkOption {
+                  type = lib.types.listOf lib.types.str;
+                  default = [
+                    config.registrationServiceUnit
+                  ]
+                  ++ (lib.lists.optional upperConfig.services.matrix-synapse.enable upperConfig.services.matrix-synapse.serviceUnit)
+                  ++ (lib.lists.optional upperConfig.services.matrix-conduit.enable "matrix-conduit.service")
+                  ++ (lib.lists.optional upperConfig.services.dendrite.enable "dendrite.service");
+
+                  defaultText = ''
+                    [ config.registrationServiceUnit ] ++
+                    (lib.lists.optional upperConfig.services.matrix-synapse.enable upperConfig.services.matrix-synapse.serviceUnit) ++
+                    (lib.lists.optional upperConfig.services.matrix-conduit.enable "matrix-conduit.service") ++
+                    (lib.lists.optional upperConfig.services.dendrite.enable "dendrite.service");
+                  '';
+                  description = ''
+                    List of Systemd services to require and wait for when starting the application service.
+                  '';
+                };
+
+                serviceUnit = lib.mkOption {
+                  type = lib.types.str;
+                  readOnly = true;
+                  description = ''
+                    The systemd unit (a service or a target) for other services to depend on if they
+                    need to be started after matrix-synapse.
+
+                    This option is useful as the actual parent unit for all matrix-synapse processes
+                    changes when configuring workers.
+                  '';
+                };
+
+                registrationServiceUnit = lib.mkOption {
+                  type = lib.types.str;
+                  readOnly = true;
+                  description = ''
+                    The registration service that generates the registration file.
+
+                    Systemd unit (a service or a target) for other services to depend on if they
+                    need to be started after mautrix-meta registration service.
+
+                    This option is useful as the actual parent unit for all matrix-synapse processes
+                    changes when configuring workers.
+                  '';
+                };
+              };
+
+              config = {
+                serviceUnit = (metaName name) + ".service";
+                registrationServiceUnit = (metaName name) + "-registration.service";
+                registrationFile = (fullDataDir config) + "/meta-registration.yaml";
+              };
+            }
+          )
+        );
+
+        description = ''
+          Configuration of multiple `mautrix-meta` instances.
+          `services.mautrix-meta.instances.facebook` and `services.mautrix-meta.instances.instagram`
+          come preconfigured with network.mode, appservice.id, bot username, display name and avatar.
+        '';
+
+        example = ''
+          {
+            facebook = {
+              enable = true;
+              settings = {
+                homeserver.domain = "example.com";
+              };
+            };
+
+            instagram = {
+              enable = true;
+              settings = {
+                homeserver.domain = "example.com";
+              };
+            };
+
+            messenger = {
+              enable = true;
+              settings = {
+                network.mode = "messenger";
+                homeserver.domain = "example.com";
+                appservice = {
+                  id = "messenger";
+                  bot = {
+                    username = "messengerbot";
+                    displayname = "Messenger bridge bot";
+                    avatar = "mxc://maunium.net/ygtkteZsXnGJLJHRchUwYWak";
+                  };
+                };
+              };
+            };
+          }
+        '';
+      };
+    };
+  };
+
+  config = lib.mkMerge [
+    (lib.mkIf (enabledInstances != { }) {
+      assertions = lib.mkMerge (
+        lib.attrValues (
+          lib.mapAttrs (name: cfg: [
+            {
+              assertion = cfg.settings.homeserver.domain != "" && cfg.settings.homeserver.address != "";
+              message = ''
+                The options with information about the homeserver:
+                `services.mautrix-meta.instances.${name}.settings.homeserver.domain` and
+                `services.mautrix-meta.instances.${name}.settings.homeserver.address` have to be set.
+              '';
+            }
+            {
+              assertion = builtins.elem cfg.settings.network.mode [
+                "facebook"
+                "facebook-tor"
+                "messenger"
+                "instagram"
+              ];
+              message = ''
+                The option `services.mautrix-meta.instances.${name}.settings.network.mode` has to be set
+                to one of: facebook, facebook-tor, messenger, instagram.
+                This configures the mode of the bridge.
+              '';
+            }
+            {
+              assertion = cfg.settings.bridge.permissions != { };
+              message = ''
+                The option `services.mautrix-meta.instances.${name}.settings.bridge.permissions` has to be set.
+              '';
+            }
+            {
+              assertion = cfg.settings.appservice.id != "";
+              message = ''
+                The option `services.mautrix-meta.instances.${name}.settings.appservice.id` has to be set.
+              '';
+            }
+            {
+              assertion = cfg.settings.appservice.bot.username != "";
+              message = ''
+                The option `services.mautrix-meta.instances.${name}.settings.appservice.bot.username` has to be set.
+              '';
+            }
+            {
+              assertion = !(cfg.settings ? bridge.disable_xma);
+              message = ''
+                The option `bridge.disable_xma` has been moved to `network.disable_xma_always`. Please [migrate your configuration](https://github.com/mautrix/meta/releases/tag/v0.4.0). You may wish to use [the auto-migration code](https://github.com/mautrix/meta/blob/f5440b05aac125b4c95b1af85635a717cbc6dd0e/cmd/mautrix-meta/legacymigrate.go#L23) for reference.
+              '';
+            }
+            {
+              assertion = !(cfg.settings ? bridge.displayname_template);
+              message = ''
+                The option `bridge.displayname_template` has been moved to `network.displayname_template`. Please [migrate your configuration](https://github.com/mautrix/meta/releases/tag/v0.4.0). You may wish to use [the auto-migration code](https://github.com/mautrix/meta/blob/f5440b05aac125b4c95b1af85635a717cbc6dd0e/cmd/mautrix-meta/legacymigrate.go#L23) for reference.
+              '';
+            }
+            {
+              assertion = !(cfg.settings ? meta);
+              message = ''
+                The options in `meta` have been moved to `network`. Please [migrate your configuration](https://github.com/mautrix/meta/releases/tag/v0.4.0). You may wish to use [the auto-migration code](https://github.com/mautrix/meta/blob/f5440b05aac125b4c95b1af85635a717cbc6dd0e/cmd/mautrix-meta/legacymigrate.go#L23) for reference.
+              '';
+            }
+          ]) enabledInstances
+        )
+      );
+
+      users.users = lib.mapAttrs' (
+        name: cfg:
+        lib.nameValuePair "mautrix-meta-${name}" {
+          isSystemUser = true;
+          group = "mautrix-meta";
+          extraGroups = [ "mautrix-meta-registration" ];
+          description = "Mautrix-Meta-${name} bridge user";
+        }
+      ) enabledInstances;
+
+      users.groups.mautrix-meta = { };
+      users.groups.mautrix-meta-registration = {
+        members = lib.lists.optional config.services.matrix-synapse.enable "matrix-synapse";
+      };
+
+      services.matrix-synapse = lib.mkIf config.services.matrix-synapse.enable synapseRegistration.services.matrix-synapse;
+
+      systemd.services = lib.mkMerge [
+        {
+          matrix-synapse = lib.mkIf config.services.matrix-synapse.enable synapseRegistration.systemd.services.matrix-synapse;
+        }
+
+        (lib.mapAttrs' (
+          name: cfg:
+          lib.nameValuePair "${metaName name}-registration" {
+            description = "Mautrix-Meta registration generation service - ${metaName name}";
+
+            path = [
+              pkgs.yq
+              upperCfg.package
+            ];
+
+            script = ''
+              # substitute the settings file by environment variables
+              # in this case read from EnvironmentFile
+              rm -f '${settingsFile cfg}'
+              old_umask=$(umask)
+              umask 0177
+              ${common.substitute (settingsFileUnsubstituted cfg) (settingsFile cfg)}
+
+              config_has_tokens=$(yq '.appservice | has("as_token") and has("hs_token")' '${settingsFile cfg}')
+              registration_already_exists=$([[ -f '${cfg.registrationFile}' ]] && echo "true" || echo "false")
+
+              echo "There are tokens in the config: $config_has_tokens"
+              echo "Registration already existed: $registration_already_exists"
+
+              # tokens not configured from config/environment file, and registration file
+              # is already generated, override tokens in config to make sure they are not lost
+              if [[ $config_has_tokens == "false" && $registration_already_exists == "true" ]]; then
+                echo "Copying as_token, hs_token from registration into configuration"
+                yq -sY '${common.tokensFromRegistration}' '${settingsFile cfg}' '${cfg.registrationFile}' \
+                  > '${settingsFile cfg}.tmp'
+                mv '${settingsFile cfg}.tmp' '${settingsFile cfg}'
+              fi
+
+              # make sure --generate-registration does not affect config.yaml
+              cp '${settingsFile cfg}' '${settingsFile cfg}.tmp'
+
+              echo "Generating registration file"
+              ${lib.getExe' upperCfg.package (packageName cfg.settings.network.mode)} \
+                --generate-registration \
+                --config='${settingsFile cfg}.tmp' \
+                --registration='${cfg.registrationFile}'
+
+              rm '${settingsFile cfg}.tmp'
+
+              # no tokens configured, and new were just generated by generate registration for first time
+              if [[ $config_has_tokens == "false" && $registration_already_exists == "false" ]]; then
+                echo "Copying newly generated as_token, hs_token from registration into configuration"
+                yq -sY '${common.tokensFromRegistration}' '${settingsFile cfg}' '${cfg.registrationFile}' \
+                  > '${settingsFile cfg}.tmp'
+                mv '${settingsFile cfg}.tmp' '${settingsFile cfg}'
+              fi
+
+              # Make sure correct tokens are in the registration file
+              if [[ $config_has_tokens == "true" || $registration_already_exists == "true" ]]; then
+                echo "Copying as_token, hs_token from configuration to the registration file"
+                yq -sY '${common.tokensToRegistration}' '${settingsFile cfg}' '${cfg.registrationFile}' \
+                  > '${cfg.registrationFile}.tmp'
+                mv '${cfg.registrationFile}.tmp' '${cfg.registrationFile}'
+              fi
+
+              umask $old_umask
+
+              chown :mautrix-meta-registration '${cfg.registrationFile}'
+              chmod 640 '${cfg.registrationFile}'
+            '';
+
+            serviceConfig = {
+              Type = "oneshot";
+              UMask = 27;
+
+              User = "mautrix-meta-${name}";
+              Group = "mautrix-meta";
+
+              SystemCallFilter = [ "@system-service" ];
+
+              ProtectSystem = "strict";
+              ProtectHome = true;
+
+              ReadWritePaths = fullDataDir cfg;
+              StateDirectory = cfg.dataDir;
+              EnvironmentFile = cfg.environmentFile;
+            };
+
+            restartTriggers = [ (settingsFileUnsubstituted cfg) ];
+          }
+        ) enabledInstances)
+
+        (lib.mapAttrs' (
+          name: cfg:
+          lib.nameValuePair "${metaName name}" {
+            description = "Mautrix-Meta bridge - ${metaName name}";
+            wantedBy = [ "multi-user.target" ];
+            wants = [ "network-online.target" ] ++ cfg.serviceDependencies;
+            after = [ "network-online.target" ] ++ cfg.serviceDependencies;
+
+            serviceConfig = common.daemonSandbox // {
+              Type = "simple";
+
+              User = "mautrix-meta-${name}";
+              Group = "mautrix-meta";
+
+              MemoryDenyWriteExecute = true;
+              NoNewPrivileges = true;
+              Restart = "on-failure";
+              RestartSec = "30s";
+              SystemCallFilter = [ "@system-service" ];
+              UMask = 27;
+
+              WorkingDirectory = fullDataDir cfg;
+              ReadWritePaths = fullDataDir cfg;
+              StateDirectory = cfg.dataDir;
+              EnvironmentFile = cfg.environmentFile;
+
+              ExecStart = lib.escapeShellArgs [
+                (lib.getExe' upperCfg.package (packageName cfg.settings.network.mode))
+                "--config=${settingsFile cfg}"
+              ];
+            };
+            restartTriggers = [ (settingsFileUnsubstituted cfg) ];
+          }
+        ) enabledInstances)
+      ];
+    })
+    {
+      services.mautrix-meta.instances =
+        let
+          inherit (lib.modules) mkDefault;
+        in
+        {
+          instagram = {
+            settings = {
+              network.mode = mkDefault "instagram";
+
+              appservice = {
+                id = mkDefault "instagram";
+                port = mkDefault 29320;
+                bot = {
+                  username = mkDefault "instagrambot";
+                  displayname = mkDefault "Instagram bridge bot";
+                  avatar = mkDefault "mxc://maunium.net/JxjlbZUlCPULEeHZSwleUXQv";
+                };
+                username_template = mkDefault "instagram_{{.}}";
+              };
+            };
+          };
+          facebook = {
+            settings = {
+              network.mode = mkDefault "facebook";
+
+              appservice = {
+                id = mkDefault "facebook";
+                port = mkDefault 29321;
+                bot = {
+                  username = mkDefault "facebookbot";
+                  displayname = mkDefault "Facebook bridge bot";
+                  avatar = mkDefault "mxc://maunium.net/ygtkteZsXnGJLJHRchUwYWak";
+                };
+                username_template = mkDefault "facebook_{{.}}";
+              };
+            };
+          };
+        };
+    }
+  ];
+
+  meta.maintainers = [ lib.maintainers.eymeric ];
+}
diff --git a/nixos/modules/services/matrix/mautrix/signal.md b/nixos/modules/services/matrix/mautrix/signal.md
new file mode 100644
index 000000000000..da65964e1504
--- /dev/null
+++ b/nixos/modules/services/matrix/mautrix/signal.md
@@ -0,0 +1,32 @@
+# Mautrix-Signal {#module-services-mautrix-signal}
+
+[Mautrix-Signal](https://github.com/mautrix/signal) is a Matrix-Signal puppeting bridge.
+
+## Configuration {#module-services-mautrix-signal-configuration}
+
+1. Set [](#opt-services.mautrix-signal.enable) to `true`. The service will use
+   SQLite by default.
+2. To create your configuration check the default configuration for
+   [](#opt-services.mautrix-signal.settings). To obtain the complete default
+   configuration, run
+   `nix-shell -p mautrix-signal --run "mautrix-signal -c default.yaml -e"`.
+
+::: {.warning}
+Mautrix-Signal allows for some options like `encryption.pickle_key`,
+`provisioning.shared_secret`, allow the value `generate` to be set.
+Since the configuration file is regenerated on every start of the
+service, the generated values would be discarded and might break your
+installation. Instead, set those values via
+[](#opt-services.mautrix-signal.environmentFile).
+:::
+
+## Migrating from an older configuration {#module-services-mautrix-signal-migrate-configuration}
+
+With Mautrix-Signal v0.7.0 the configuration has been rearranged. Mautrix-Signal
+performs an automatic configuration migration so your pre-0.7.0 configuration
+should just continue to work.
+
+In case you want to update your NixOS configuration, compare the migrated configuration
+at `/var/lib/mautrix-signal/config.yaml` with the default configuration
+(`nix-shell -p mautrix-signal --run "mautrix-signal -c example.yaml -e"`) and
+update your module configuration accordingly.
diff --git a/nixos/modules/services/matrix/mautrix/signal.nix b/nixos/modules/services/matrix/mautrix/signal.nix
new file mode 100644
index 000000000000..cb327869d31b
--- /dev/null
+++ b/nixos/modules/services/matrix/mautrix/signal.nix
@@ -0,0 +1,28 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  common = import ./common.nix { inherit lib pkgs; };
+in
+common.mkBridgeV2 {
+  inherit config;
+  name = "signal";
+  description = "mautrix-signal, a Matrix-Signal puppeting bridge";
+  botDisplayName = "Signal Bridge Bot";
+  port = 29328;
+  commandPrefix = "!signal";
+  databaseType = "sqlite3";
+  network.displayname_template = "{{or .ProfileName .PhoneNumber \"Unknown user\"}}";
+  meta = {
+    buildDocsInSandbox = false;
+    doc = ./signal.md;
+    maintainers = with lib.maintainers; [
+      eymeric
+      pentane
+      frederictobiasc
+    ];
+  };
+}
diff --git a/nixos/modules/services/matrix/mautrix/telegram.md b/nixos/modules/services/matrix/mautrix/telegram.md
new file mode 100644
index 000000000000..4e99c6aa326d
--- /dev/null
+++ b/nixos/modules/services/matrix/mautrix/telegram.md
@@ -0,0 +1,36 @@
+# Mautrix-Telegram {#module-services-mautrix-telegram}
+
+Mautrix-Telegram bridges Matrix and Telegram. To supply the MTProto API
+credentials without adding them to the Nix store, use an environment file
+containing `TELEGRAM_CFG_NETWORK__API_ID` and `TELEGRAM_CFG_NETWORK__API_HASH`.
+
+```nix
+{
+  services.mautrix-telegram = {
+    enable = true;
+    environmentFile = "/etc/mautrix/telegram.env";
+    settings = {
+      env_config_prefix = "TELEGRAM_CFG_";
+      homeserver = {
+        address = "http://127.0.0.1:8008";
+        domain = "example.org";
+      };
+      bridge.permissions."@alice:example.org" = "user";
+    };
+  };
+}
+```
+
+Create the environment file yourself or use a file supplied by your secret
+manager. The module does not create it.
+
+## Migrate from the Python bridge {#module-services-mautrix-telegram-migrate}
+
+Stop the Python bridge and back up its database, configuration, and appservice
+registration. Run Go 26.09 against the existing database to migrate it. Port
+the configuration to NixOS using `settings.network` for Telegram options and
+`settings.database` for the database connection. Preserve the migrated pickle
+key if encryption was enabled.
+
+See the [upstream migration notes](https://github.com/mautrix/telegram/releases/tag/v0.2604.0)
+for relaybot, group portal, and management room changes.
diff --git a/nixos/modules/services/matrix/mautrix/telegram.nix b/nixos/modules/services/matrix/mautrix/telegram.nix
new file mode 100644
index 000000000000..f633d123bc26
--- /dev/null
+++ b/nixos/modules/services/matrix/mautrix/telegram.nix
@@ -0,0 +1,55 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  common = import ./common.nix { inherit lib pkgs; };
+  cfg = config.services.mautrix-telegram;
+in
+common.mkBridgeV2 {
+  inherit config;
+  name = "telegram";
+  description = "Mautrix-Telegram, a Matrix-Telegram puppeting bridge";
+  botDisplayName = "Telegram Bridge Bot";
+  commandPrefix = "!tg";
+  port = 8080;
+  appservice = {
+    hostname = "0.0.0.0";
+    address = "http://localhost:8080";
+  };
+  network.displayname_template = "{{ if .Deleted }}Deleted account {{ .UserID }}{{ else }}{{ .FullName }}{{ end }}";
+  extraPackages = [ pkgs.lottieconverter ];
+  separateRegistration = true;
+  extraAssertions = [
+    {
+      assertion =
+        !(cfg.settings ? telegram)
+        && !(cfg.settings ? bridge.relaybot)
+        && !(builtins.isString (cfg.settings.appservice.database or null));
+      message = ''
+        services.mautrix-telegram.settings contains Python bridge options
+        (telegram, bridge.relaybot, or a string appservice.database).
+        Back up the bridge database and use the Go schema (network and database).
+      '';
+    }
+  ];
+  settingsExample = lib.literalExpression ''
+    {
+      homeserver.address = "http://localhost:8008";
+      homeserver.domain = "example.org";
+      bridge.permissions."@alice:example.org" = "user";
+      env_config_prefix = "TELEGRAM_CFG_";
+    }
+  '';
+  meta = {
+    buildDocsInSandbox = false;
+    doc = ./telegram.md;
+    maintainers = with lib.maintainers; [
+      euxane
+      eymeric
+      vskilet
+    ];
+  };
+}
diff --git a/nixos/modules/services/matrix/mautrix/whatsapp.md b/nixos/modules/services/matrix/mautrix/whatsapp.md
new file mode 100644
index 000000000000..7a589a372996
--- /dev/null
+++ b/nixos/modules/services/matrix/mautrix/whatsapp.md
@@ -0,0 +1,32 @@
+# Mautrix-Whatsapp {#module-services-mautrix-whatsapp}
+
+[Mautrix-Whatsapp](https://github.com/mautrix/whatsapp) is a Matrix-Whatsapp puppeting bridge.
+
+## Configuration {#module-services-mautrix-whatsapp-configuration}
+
+1. Set [](#opt-services.mautrix-whatsapp.enable) to `true`. The service will use
+   SQLite by default.
+2. To create your configuration check the default configuration for
+   [](#opt-services.mautrix-whatsapp.settings). To obtain the complete default
+   configuration, run
+   `nix-shell -p mautrix-whatsapp --run "mautrix-whatsapp -c default.yaml -e"`.
+
+::: {.warning}
+Mautrix-Whatsapp allows for some options like `encryption.pickle_key`,
+`provisioning.shared_secret`, to allow the value `generate` to be set.
+Since the configuration file is regenerated on every start of the
+service, the generated values would be discarded and might break your
+installation. Instead, set those values via
+[](#opt-services.mautrix-whatsapp.environmentFile).
+:::
+
+## Migrating from an older configuration {#module-services-mautrix-whatsapp-migrate-configuration}
+
+With Mautrix-Whatsapp v0.11.0 the configuration has been rearranged. Mautrix-Whatsapp
+performs an automatic configuration migration so your pre-0.7.0 configuration
+should just continue to work.
+
+In case you want to update your NixOS configuration, compare the migrated configuration
+at `/var/lib/mautrix-whatsapp/config.yaml` with the default configuration
+(`nix-shell -p mautrix-whatsapp --run "mautrix-whatsapp -c example.yaml -e"`) and
+update your module configuration accordingly.
diff --git a/nixos/modules/services/matrix/mautrix/whatsapp.nix b/nixos/modules/services/matrix/mautrix/whatsapp.nix
new file mode 100644
index 000000000000..f0e0076f0aa1
--- /dev/null
+++ b/nixos/modules/services/matrix/mautrix/whatsapp.nix
@@ -0,0 +1,31 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  common = import ./common.nix { inherit lib pkgs; };
+in
+common.mkBridgeV2 {
+  inherit config;
+  name = "whatsapp";
+  description = "Mautrix-WhatsApp, a Matrix-WhatsApp puppeting bridge";
+  botDisplayName = "WhatsApp Bridge Bot";
+  port = 29318;
+  commandPrefix = "!wa";
+  network = {
+    displayname_template = "{{or .BusinessName .PushName .Phone}} (WA)";
+    identity_change_notices = true;
+    history_sync.request_full_sync = true;
+  };
+  meta = {
+    buildDocsInSandbox = false;
+    doc = ./whatsapp.md;
+    maintainers = with lib.maintainers; [
+      eymeric
+      pentane
+      frederictobiasc
+    ];
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index af6ef0de25b8..fc1d9ea545aa 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1130,6 +1130,7 @@ in
   mautrix-discord = runTest ./matrix/mautrix-discord.nix;
   mautrix-meta-postgres = runTest ./matrix/mautrix-meta-postgres.nix;
   mautrix-meta-sqlite = runTest ./matrix/mautrix-meta-sqlite.nix;
+  mautrix-telegram = runTest ./matrix/mautrix-telegram.nix;
   mealie = runTest ./mealie.nix;
   mediamtx = runTest ./mediamtx.nix;
   mediatomb = runTest ./mediatomb.nix;
diff --git a/nixos/tests/matrix/mautrix-telegram.nix b/nixos/tests/matrix/mautrix-telegram.nix
new file mode 100644
index 000000000000..f6349d09f761
--- /dev/null
+++ b/nixos/tests/matrix/mautrix-telegram.nix
@@ -0,0 +1,52 @@
+{ pkgs, ... }:
+{
+  name = "mautrix-telegram";
+  meta.maintainers = pkgs.mautrix-telegram.meta.maintainers;
+
+  nodes.server = {
+    services.matrix-synapse = {
+      enable = true;
+      settings = {
+        server_name = "homeserver";
+        database.name = "sqlite3";
+      };
+    };
+
+    services.mautrix-telegram = {
+      enable = true;
+      environmentFile = pkgs.writeText "telegram-test.env" ''
+        TELEGRAM_CFG_NETWORK__API_ID=123456
+        TELEGRAM_CFG_NETWORK__API_HASH=0123456789abcdef0123456789abcdef
+      '';
+      settings = {
+        homeserver.address = "http://127.0.0.1:8008";
+        env_config_prefix = "TELEGRAM_CFG_";
+        bridge.permissions."@alice:homeserver" = "user";
+        appservice.hostname = "127.0.0.1";
+      };
+    };
+    environment.systemPackages = [
+      pkgs.curl
+      pkgs.yq
+    ];
+  };
+
+  # Test the Matrix side without contacting Telegram.
+  testScript = ''
+    import shlex
+
+    start_all()
+    server.wait_for_unit("mautrix-telegram-registration.service")
+    server.wait_for_unit("matrix-synapse.service")
+    server.wait_for_open_port(8080)
+    registration = "/var/lib/mautrix-telegram/telegram-registration.yaml"
+    token = server.succeed(f"yq -r .as_token {registration}").strip()
+    assert token and token != "null"
+    server.wait_until_succeeds(shlex.join([
+        "curl", "--fail", "--silent", "--show-error",
+        "-H", f"Authorization: Bearer {token}", "-H", "Content-Type: application/json",
+        "--data", "{}",
+        "http://127.0.0.1:8008/_matrix/client/v1/appservice/telegram/ping?user_id=%40telegrambot%3Ahomeserver",
+    ]))
+  '';
+}
diff --git a/pkgs/by-name/ma/mautrix-telegram/0001-Re-add-entrypoint.patch b/pkgs/by-name/ma/mautrix-telegram/0001-Re-add-entrypoint.patch
deleted file mode 100644
index a1a732bbbeab..000000000000
--- a/pkgs/by-name/ma/mautrix-telegram/0001-Re-add-entrypoint.patch
+++ /dev/null
@@ -1,27 +0,0 @@
-From f4a612e1c8501d2a1683003bb121daa6d46155ca Mon Sep 17 00:00:00 2001
-From: Maximilian Bosch <maximilian@mbosch.me>
-Date: Sun, 29 Nov 2020 20:45:16 +0100
-Subject: [PATCH 1/2] Re-add entrypoint
-
----
- setup.py | 6 ++++++
- 1 file changed, 6 insertions(+)
-
-diff --git a/setup.py b/setup.py
-index ea001e5..e1ca536 100644
---- a/setup.py
-+++ b/setup.py
-@@ -54,6 +54,12 @@ setuptools.setup(
-     extras_require=extras_require,
-     python_requires="~=3.7",
-
-+    entry_points={
-+        'console_scripts': [
-+            'mautrix-telegram=mautrix_telegram.__main__:main'
-+        ]
-+    },
-+
-     classifiers=[
-         "Development Status :: 4 - Beta",
-         "License :: OSI Approved :: GNU Affero General Public License v3 or later (AGPLv3+)",
-
diff --git a/pkgs/by-name/ma/mautrix-telegram/0002-use-importlib-resources.patch b/pkgs/by-name/ma/mautrix-telegram/0002-use-importlib-resources.patch
deleted file mode 100644
index bcacda11ca52..000000000000
--- a/pkgs/by-name/ma/mautrix-telegram/0002-use-importlib-resources.patch
+++ /dev/null
@@ -1,36 +0,0 @@
-diff --git a/mautrix_telegram/web/public/__init__.py b/mautrix_telegram/web/public/__init__.py
-index cde3735..d911779 100644
---- a/mautrix_telegram/web/public/__init__.py
-+++ b/mautrix_telegram/web/public/__init__.py
-@@ -23,7 +23,7 @@ import time
- 
- from aiohttp import web
- from mako.template import Template
--import pkg_resources
-+from importlib.resources import files
- 
- from mautrix.types import UserID
- from mautrix.util.signed_token import sign_token, verify_token
-@@ -45,11 +45,11 @@ class PublicBridgeWebsite(AuthAPI):
-         self.secret_key = "".join(random.choices(string.ascii_lowercase + string.digits, k=64))
- 
-         self.login = Template(
--            pkg_resources.resource_string("mautrix_telegram", "web/public/login.html.mako")
-+            files("mautrix_telegram").joinpath("web/public/login.html.mako").read_bytes()
-         )
- 
-         self.mx_login = Template(
--            pkg_resources.resource_string("mautrix_telegram", "web/public/matrix-login.html.mako")
-+            files("mautrix_telegram").joinpath("web/public/matrix-login.html.mako").read_bytes()
-         )
- 
-         self.app = web.Application(loop=loop)
-@@ -58,7 +58,7 @@ class PublicBridgeWebsite(AuthAPI):
-         self.app.router.add_route("GET", "/matrix-login", self.get_matrix_login)
-         self.app.router.add_route("POST", "/matrix-login", self.post_matrix_login)
-         self.app.router.add_static(
--            "/", pkg_resources.resource_filename("mautrix_telegram", "web/public/")
-+            "/", str(files("mautrix_telegram").joinpath("web/public/"))
-         )
- 
-     def make_token(self, mxid: str, endpoint: str = "/login", expires_in: int = 900) -> str:
diff --git a/pkgs/by-name/ma/mautrix-telegram/package.nix b/pkgs/by-name/ma/mautrix-telegram/package.nix
index 2f6546a74b33..a69b0fa301f3 100644
--- a/pkgs/by-name/ma/mautrix-telegram/package.nix
+++ b/pkgs/by-name/ma/mautrix-telegram/package.nix
@@ -1,115 +1,65 @@
 {
   lib,
-  fetchPypi,
+  stdenv,
+  buildGoModule,
   fetchFromGitHub,
-  python3,
-  openssl,
-
-  withE2BE ? true,
+  olm,
+  nixosTests,
+  versionCheckHook,
+  withGoolm ? false,
 }:
 
-let
-  # tulir-telethon is a fork of telethon used only by mautrix-telegram. It is
-  # built standalone rather than via telethon.overrideAttrs so it does not
-  # inherit telethon's `disabled = pythonAtLeast "3.14"` (which exists only
-  # because telethon's *tests* fail on 3.14). This fork skips the test suite.
-  #
-  # Kept as a local let binding rather than a top-level package: the upstream
-  # Python version is EOL (being rewritten in Go), so splitting it out would
-  # only add maintenance surface for code that will soon be replaced.
-  tulir-telethon = python3.pkgs.buildPythonPackage {
-    pname = "tulir_telethon";
-    version = "1.99.0a6";
-    pyproject = true;
-    src = fetchFromGitHub {
-      owner = "tulir";
-      repo = "Telethon";
-      tag = "v1.99.0a6";
-      hash = "sha256-ulnA+xKbZDOTzXYmF9oBWNBNhgxSiF+mKx1ijoCyo/w=";
-    };
-    postPatch = ''
-      substituteInPlace telethon/crypto/libssl.py --replace-fail \
-        "ctypes.util.find_library('ssl')" "'${lib.getLib openssl}/lib/libssl.so'"
-    '';
-    build-system = [
-      python3.pkgs.setuptools
-    ];
-    dependencies = with python3.pkgs; [
-      pyaes
-      rsa
-    ];
-    dontUsePytestCheck = true;
-  };
-in
-python3.pkgs.buildPythonApplication (finalAttrs: {
+buildGoModule (finalAttrs: {
   pname = "mautrix-telegram";
-  version = "0.15.3";
-  pyproject = true;
+  version = "26.09";
+  # Git tags use a different version scheme from the bridge's reported version.
+  tag = "v0.2609.0";
+
+  __structuredAttrs = true;
+  strictDeps = true;
 
   src = fetchFromGitHub {
     owner = "mautrix";
     repo = "telegram";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-w3BqWyAJV/lZPoOFDzxhootpw451lYruwM9efwS6cEc=";
+    inherit (finalAttrs) tag;
+    hash = "sha256-M8kQap14MRh3tlqOe7JxLkJlsNsJY/COztv0AqvdgF0=";
   };
 
-  build-system = with python3.pkgs; [ setuptools ];
+  vendorHash = "sha256-qW/v/QmhQRF2SAMUNXE2mfVGVEp+DU3gESWVRKHqfGM=";
 
-  patches = [
-    ./0001-Re-add-entrypoint.patch
-    ./0002-use-importlib-resources.patch
+  ldflags = [
+    "-s"
+    "-w"
+    "-X"
+    "main.Tag=${finalAttrs.tag}"
   ];
 
-  pythonRelaxDeps = [
-    "mautrix"
-    "ruamel.yaml"
-  ];
+  # The resulting binary links to libstdc++ as well as libolm.
+  buildInputs = (lib.optional (!withGoolm) olm) ++ [ stdenv.cc.cc.lib ];
 
-  dependencies =
-    with python3.pkgs;
-    [
-      ruamel-yaml
-      python-magic
-      commonmark
-      aiohttp
-      yarl
-      (mautrix.override { withOlm = withE2BE; })
-      tulir-telethon
-      asyncpg
-      mako
-      setuptools
-      # speedups
-      cryptg
-      aiodns
-      brotli
-      # qr_login
-      pillow
-      qrcode
-      # formattednumbers
-      phonenumbers
-      # metrics
-      prometheus-client
-      # sqlite
-      aiosqlite
-      # proxy support
-      pysocks
-    ]
-    ++ lib.optionals withE2BE [
-      # e2be
-      python-olm
-      pycryptodome
-      unpaddedbase64
-    ];
+  # Run the bridge's offline tests, not the vendored Telegram client's
+  # integration suite, which also exercises the live Telegram API.
+  checkPhase = ''
+    runHook preCheck
+    go test ./pkg/connector/telegramfmt ./pkg/connector/waveform
+    runHook postCheck
+  '';
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.tests.mautrix-telegram = nixosTests.mautrix-telegram;
 
-  # has no tests
-  doCheck = false;
+  tags = lib.optional withGoolm "goolm";
 
   meta = {
     homepage = "https://github.com/mautrix/telegram";
+    changelog = "https://github.com/mautrix/telegram/releases/tag/${finalAttrs.tag}";
     description = "Matrix-Telegram hybrid puppeting/relaybot bridge";
     license = lib.licenses.agpl3Plus;
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [
+      bartoostveen
+      eymeric
       nyanloutre
       nickcao
     ];
