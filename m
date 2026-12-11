From: "eymeric" <hatchchien@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/16] nixos/mautrix: scope secret environment files to registration
Date: Fri, 11 Dec 2026 22:12:54 +0000
Message-ID: <601053.patch.1b6be22abb72@nixpkgs.nixlore.dev>
In-Reply-To: <601053@nixpkgs.nixlore.dev>
References: <601053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601053/commits/1b6be22abb725444f6c0e322803b5463e8bcacdf
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity (Gemini 4 Neon)
Assisted-by: OpenCode (GPT-6.2 Sol)
---
 nixos/modules/services/matrix/mautrix/common.nix | 11 +++++++++--
 nixos/tests/matrix/mautrix.nix                   |  7 +++++++
 2 files changed, 16 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/matrix/mautrix/common.nix b/nixos/modules/services/matrix/mautrix/common.nix
index abcdc29ffc44..85a415d61510 100644
--- a/nixos/modules/services/matrix/mautrix/common.nix
+++ b/nixos/modules/services/matrix/mautrix/common.nix
@@ -251,7 +251,9 @@ let
         default = [ ];
         description = ''
           Files containing systemd environment assignments, loaded in order
-          for both registration and the bridge. Used for secret substitution:
+          by the registration service. Supply these files yourself or use paths
+          provided by your secret manager. The module does not create the files
+          or require a particular directory. Used for secret substitution:
           references such as `$VARIABLE` and `''${VARIABLE}` inside string values
           of `settings` are expanded (`$$` produces a literal `$`, and a `json::`
           prefix parses the substituted value as JSON).
@@ -267,6 +269,9 @@ let
           distinct prefix such as `"BRIDGECFG_"`. For example,
           `BRIDGECFG_APPSERVICE__PORT` then sets `appservice.port`. The bridge
           interprets every variable with that prefix as a configuration key.
+          This opt-in also loads the entire environment file into the bridge
+          process, where its children can inherit it. Prefer substitution if you
+          do not need native overrides.
         '';
       };
 
@@ -335,6 +340,8 @@ let
       envFiles =
         lib.optional (bridgeCfg.environmentFile != null) bridgeCfg.environmentFile
         ++ bridgeCfg.environmentFiles;
+      envConfigPrefix = bridgeCfg.settings.env_config_prefix or null;
+      useNativeEnvironment = schema == "bridgev2" && envConfigPrefix != null && envConfigPrefix != "";
       executablePath = lib.getExe' bridgeCfg.package executable;
       commonServiceConfig =
         sandbox
@@ -342,7 +349,6 @@ let
           User = unit;
           Group = unit;
           WorkingDirectory = dataDir;
-          EnvironmentFile = envFiles;
         }
         // (
           if isUnderVarLib then
@@ -521,6 +527,7 @@ let
           '';
           restartTriggers = [ configFile ];
           serviceConfig = commonServiceConfig // {
+            EnvironmentFile = lib.mkIf useNativeEnvironment envFiles;
             Type = "simple";
             PrivateUsers = true;
             MemoryDenyWriteExecute = lib.mkIf memoryDenyWriteExecute true;
diff --git a/nixos/tests/matrix/mautrix.nix b/nixos/tests/matrix/mautrix.nix
index acd639679e33..2ccacf0606aa 100644
--- a/nixos/tests/matrix/mautrix.nix
+++ b/nixos/tests/matrix/mautrix.nix
@@ -148,6 +148,13 @@ in
           assert config_value(".appservice.bot.displayname") == "Test bridge bot"
           assert json.loads(config_value(".bridge.permissions")) == {"@alice:homeserver": "user"}
           assert config_value(".double_puppet.secrets[\"homeserver\"]") == "as_token:double-puppet-test-secret"
+          pid = machine.succeed("systemctl show -p MainPID --value ${unit}.service").strip()
+          env_entries = f"tr '\\0' '\\n' </proc/{pid}/environ"
+          if "${bridgeType}" == "telegram":
+              machine.succeed(env_entries + " | grep -q '^TGCFG_APPSERVICE__PORT=29317$'")
+          else:
+              machine.fail(env_entries + " | grep -q '^BOT_DISPLAYNAME='")
+              machine.fail(env_entries + " | grep -q '^MAUTRIX_.*BRIDGE_LOGIN_SHARED_SECRET='")
           assert machine.succeed("stat -c %a ${dataDir}/config.yaml").strip() == "600"
           assert machine.succeed("stat -c %a ${registrationFile}").strip() == "640"
           machine.succeed("su matrix-synapse -s /bin/sh -c 'test -r ${registrationFile}'")
