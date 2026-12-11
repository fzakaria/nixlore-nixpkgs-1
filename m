From: "eymeric" <hatchchien@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/16] nixos/mautrix-telegram: guard legacy database upgrades
Date: Fri, 11 Dec 2026 22:12:58 +0000
Message-ID: <601053.patch.997424b5a5ab@nixpkgs.nixlore.dev>
In-Reply-To: <601053@nixpkgs.nixlore.dev>
References: <601053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601053/commits/997424b5a5ab0b4764353c97264102905330dbbe
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: opencode (GPT-6.1 Sol)
Assisted-by: Antigravity (Gemini 4 Neon)
Assisted-by: OpenCode (GPT-6.2 Sol)
---
 .../services/matrix/mautrix/telegram.md       |   7 +-
 .../services/matrix/mautrix/telegram.nix      | 143 +++++++++++-------
 nixos/tests/matrix/mautrix.nix                |  12 ++
 3 files changed, 104 insertions(+), 58 deletions(-)

diff --git a/nixos/modules/services/matrix/mautrix/telegram.md b/nixos/modules/services/matrix/mautrix/telegram.md
index 9bc1f60e0862..fa13211687bc 100644
--- a/nixos/modules/services/matrix/mautrix/telegram.md
+++ b/nixos/modules/services/matrix/mautrix/telegram.md
@@ -32,9 +32,10 @@ Go releases starting with 26.10 cannot migrate the Python database.
 
 Port the migrated settings to NixOS: use `settings.network` for MTProto
 credentials and `settings.database` for the database connection. Preserve the
-original encryption pickle key if encryption was enabled. The Go module uses
-`config.yaml`, not the old `config.json`. Archive the old configuration
-securely after verifying the migration; moving it does not migrate the database.
+original encryption pickle key if encryption was enabled. Archive the old
+`config.json` outside the bridge's data directory after verifying the migration;
+the module refuses to start the Go bridge while that file remains. Moving the
+file alone does not migrate the database.
 
 Existing Telegram and Matrix messages are not erased by migration. In a
 multi-user bridge, only one user keeps the original portal for a Telegram group
diff --git a/nixos/modules/services/matrix/mautrix/telegram.nix b/nixos/modules/services/matrix/mautrix/telegram.nix
index 777bdae23008..e09ba19a286a 100644
--- a/nixos/modules/services/matrix/mautrix/telegram.nix
+++ b/nixos/modules/services/matrix/mautrix/telegram.nix
@@ -6,64 +6,97 @@
 }:
 let
   common = import ./common.nix { inherit lib pkgs; };
+  cfg = config.services.mautrix-telegram;
 in
-common.mkBridge {
-  nixosConfig = config;
-  name = "telegram";
-  description = "Mautrix-Telegram, a Matrix-Telegram hybrid puppeting/relaybot bridge";
-  extraPackages = [ pkgs.lottieconverter ];
-  defaultSettings = {
-    network.displayname_template = "{{ if .Deleted }}Deleted account {{ .UserID }}{{ else }}{{ .FullName }}{{ end }}";
-    bridge = {
-      command_prefix = "!tg";
-      relay.enabled = true;
-      permissions."*" = "relay";
-    };
-    appservice = {
-      port = 29317;
-      id = "telegram";
-      bot = {
-        username = "telegrambot";
-        displayname = "Telegram Bridge Bot";
-      };
-      username_template = "telegram_{{.}}";
-    };
-  };
-  settingsDescription = ''
-    {file}`config.yaml` configuration as a Nix attribute set.
-    Configuration options should match those described in the example configuration.
-    Get an example configuration by executing `mautrix-telegram -c example.yaml --generate-example-config`.
-    Secret tokens (including MTProto API credentials `network.api_id` and `network.api_hash`)
-    should be specified using {option}`environmentFiles` instead of this world-readable
-    attribute set. Reference the API ID with `json::$TELEGRAM_API_ID` to read
-    it as an integer, and the API hash with `$TELEGRAM_API_HASH` to keep it a string.
-  '';
-  settingsExample = lib.literalExpression ''
-    {
-      homeserver = {
-        address = "http://localhost:8008";
-        domain = "example.com";
-      };
-      bridge.permissions = {
-        "example.com" = "user";
-        "@admin:example.com" = "admin";
+{
+  imports = [
+    (common.mkBridge {
+      nixosConfig = config;
+      name = "telegram";
+      description = "Mautrix-Telegram, a Matrix-Telegram hybrid puppeting/relaybot bridge";
+      extraPackages = [ pkgs.lottieconverter ];
+      extraAssertions = [
+        {
+          assertion =
+            !(cfg.settings ? telegram)
+            && !(cfg.settings ? bridge.relaybot)
+            && !(builtins.isString (cfg.settings.appservice.database or null));
+          message = ''
+            services.mautrix-telegram.settings still contains Python bridge options
+            (telegram, bridge.relaybot, or a string appservice.database). Migrate the
+            database with mautrix-telegram 26.04–26.09 before starting 26.11 and
+            configure the Go bridge using network and database.{type,uri}.
+          '';
+        }
+      ];
+      defaultSettings = {
+        network.displayname_template = "{{ if .Deleted }}Deleted account {{ .UserID }}{{ else }}{{ .FullName }}{{ end }}";
+        bridge = {
+          command_prefix = "!tg";
+          relay.enabled = true;
+          permissions."*" = "relay";
+        };
+        appservice = {
+          port = 29317;
+          id = "telegram";
+          bot = {
+            username = "telegrambot";
+            displayname = "Telegram Bridge Bot";
+          };
+          username_template = "telegram_{{.}}";
+        };
       };
-      network = {
-        api_id = "json::$TELEGRAM_API_ID";
-        api_hash = "$TELEGRAM_API_HASH";
+      settingsDescription = ''
+        {file}`config.yaml` configuration as a Nix attribute set.
+        Configuration options should match those described in the example configuration.
+        Get an example configuration by executing `mautrix-telegram -c example.yaml --generate-example-config`.
+        Secret tokens (including MTProto API credentials `network.api_id` and `network.api_hash`)
+        should be specified using {option}`environmentFiles` instead of this world-readable
+        attribute set. Reference the API ID with `json::$TELEGRAM_API_ID` to read
+        it as an integer, and the API hash with `$TELEGRAM_API_HASH` to keep it a string.
+      '';
+      settingsExample = lib.literalExpression ''
+        {
+          homeserver = {
+            address = "http://localhost:8008";
+            domain = "example.com";
+          };
+          bridge.permissions = {
+            "example.com" = "user";
+            "@admin:example.com" = "admin";
+          };
+          network = {
+            api_id = "json::$TELEGRAM_API_ID";
+            api_hash = "$TELEGRAM_API_HASH";
+          };
+        }
+      '';
+      settingsDefaultText = lib.literalMD ''
+        Default `sqlite3-fk-wal` database under `dataDir`, appservice listening on
+        `127.0.0.1:29317` (`http://127.0.0.1:<port>`), stdout logging, and
+        `bridge.permissions."*" = "relay"`.
+      '';
+      meta = {
+        doc = ./telegram.md;
+        maintainers = with lib.maintainers; [
+          eymeric
+          euxane
+          vskilet
+        ];
       };
-    }
-  '';
-  settingsDefaultText = lib.literalMD ''
-    Default `sqlite3-fk-wal` database under `dataDir`, appservice listening on
-    `127.0.0.1:29317` (`http://127.0.0.1:<port>`), stdout logging, and
-    `bridge.permissions."*" = "relay"`.
-  '';
-  meta = {
-    doc = ./telegram.md;
-    maintainers = with lib.maintainers; [
-      euxane
-      vskilet
+    })
+  ];
+
+  # The old NixOS module generated this file for SQLite and PostgreSQL alike.
+  # Do not open the database to determine whether the operator migrated it.
+  systemd.services.mautrix-telegram = lib.mkIf cfg.enable {
+    serviceConfig.ExecCondition = [
+      (pkgs.writeShellScript "mautrix-telegram-check-migration" ''
+        if [ -e config.json ]; then
+          echo "Found legacy $PWD/config.json. Back up the bridge and migrate the Python database using mautrix-telegram 26.04–26.09. After verifying the migration, archive config.json outside the data directory and start the service again." >&2
+          exit 1
+        fi
+      '')
     ];
   };
 }
diff --git a/nixos/tests/matrix/mautrix.nix b/nixos/tests/matrix/mautrix.nix
index 2c7d163b6dc6..5bd49a6d2594 100644
--- a/nixos/tests/matrix/mautrix.nix
+++ b/nixos/tests/matrix/mautrix.nix
@@ -246,5 +246,17 @@ in
           assert ping_status(bridge_ping, hs_token) == "200"
           assert ping_status(bridge_ping, old_hs) in ("401", "403")
     ''
+    + lib.optionalString (bridgeType == "telegram") ''
+
+      with subtest("a legacy NixOS installation is stopped before opening the database"):
+          machine.succeed("systemctl stop ${unit}.service")
+          before = machine.succeed("sha256sum ${dataDir}/${unit}.db")
+          machine.succeed("install -m0600 -o ${unit} /dev/null ${dataDir}/config.json")
+          machine.succeed("systemctl start ${unit}.service")
+          assert machine.succeed("systemctl show -p Result --value ${unit}.service").strip() == "exec-condition"
+          assert machine.succeed("sha256sum ${dataDir}/${unit}.db") == before
+          # A migrated DB with the old config archived starts normally.
+          machine.succeed("mv ${dataDir}/config.json /root/ && systemctl start ${unit}.service")
+          ping_bridge()
     '';
 }
