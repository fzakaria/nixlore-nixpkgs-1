From: "Bart Oostveen" <bart@bartoostveen.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] mautrix-telegram: 0.15.3 -> 26.09
Date: Sun, 01 Nov 2026 14:10:08 +0000
Message-ID: <581772.patch.eb44f757b93b@nixpkgs.nixlore.dev>
In-Reply-To: <581772@nixpkgs.nixlore.dev>
References: <581772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581772/commits/eb44f757b93b228e5b08316aa31c2860c0b5f441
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
 .../services/matrix/mautrix/telegram.md       |  36 +++
 .../services/matrix/mautrix/telegram.nix      | 290 +++---------------
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/matrix/mautrix-telegram.nix       |  52 ++++
 .../0001-Re-add-entrypoint.patch              |  27 --
 .../0002-use-importlib-resources.patch        |  36 ---
 pkgs/by-name/ma/mautrix-telegram/package.nix  | 126 +++-----
 10 files changed, 184 insertions(+), 398 deletions(-)
 create mode 100644 nixos/modules/services/matrix/mautrix/telegram.md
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
index efb966223136..f633d123bc26 100644
--- a/nixos/modules/services/matrix/mautrix/telegram.nix
+++ b/nixos/modules/services/matrix/mautrix/telegram.nix
@@ -1,259 +1,55 @@
 {
   config,
-  pkgs,
   lib,
+  pkgs,
   ...
 }:
 let
-  dataDir = "/var/lib/mautrix-telegram";
-  registrationFile = "${dataDir}/telegram-registration.yaml";
+  common = import ./common.nix { inherit lib pkgs; };
   cfg = config.services.mautrix-telegram;
-  settingsFormat = pkgs.formats.json { };
-  settingsFileUnsubstituted = settingsFormat.generate "mautrix-telegram-config.json" cfg.settings;
-  settingsFile = "${dataDir}/config.json";
-
 in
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
   };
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
       '';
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
+    }
   ];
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
 }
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
