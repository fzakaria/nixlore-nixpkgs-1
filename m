From: "eymeric" <hatchchien@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/16] nixosTests/mautrix: cover appservice token rotation
Date: Fri, 11 Dec 2026 22:12:57 +0000
Message-ID: <601053.patch.fa17a917eb2a@nixpkgs.nixlore.dev>
In-Reply-To: <601053@nixpkgs.nixlore.dev>
References: <601053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601053/commits/fa17a917eb2ad0ef00bbcc738b79ca9716bacb74
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: opencode (GPT-6.1 Sol)
Assisted-by: Antigravity (Gemini 4 Neon)
Assisted-by: OpenCode (GPT-6.2 Sol)
---
 .../services/matrix/mautrix/common.nix        |  9 +++
 nixos/tests/matrix/mautrix.nix                | 59 +++++++++++++++++--
 2 files changed, 63 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/matrix/mautrix/common.nix b/nixos/modules/services/matrix/mautrix/common.nix
index ae5cd3c6b145..836813be6568 100644
--- a/nixos/modules/services/matrix/mautrix/common.nix
+++ b/nixos/modules/services/matrix/mautrix/common.nix
@@ -282,6 +282,15 @@ let
           Setting `MAUTRIX_${secretPrefix}_BRIDGE_LOGIN_SHARED_SECRET` (or
           `MAUTRIX_BRIDGE_LOGIN_SHARED_SECRET` as a fallback) configures the
           double-puppeting shared secret for `settings.homeserver.domain`.
+
+          To rotate application-service tokens, reference variables from
+          `settings.appservice.as_token` and `settings.appservice.hs_token`.
+          After updating the environment file, stop `${serviceName}.service`
+          and restart `${serviceName}-registration.service`. Once registration
+          succeeds, restart the homeserver to load the new tokens, then start
+          the bridge. For Synapse with workers, restart `matrix-synapse.target`.
+          For an external homeserver, install the new `registrationFile` there
+          before restarting it.
         ''
         + lib.optionalString (schema == "bridgev2") ''
 
diff --git a/nixos/tests/matrix/mautrix.nix b/nixos/tests/matrix/mautrix.nix
index 2ccacf0606aa..2c7d163b6dc6 100644
--- a/nixos/tests/matrix/mautrix.nix
+++ b/nixos/tests/matrix/mautrix.nix
@@ -5,6 +5,7 @@
 let
   unit = "mautrix-${bridgeType}";
   dataDir = "/var/lib/${unit}";
+  rotationEnv = "/run/${unit}-tokens.env";
   encryption = {
     allow = false;
     default = false;
@@ -53,9 +54,12 @@ in
           TELEGRAM_API_HASH=0123456789abcdef0123456789abcdef
           TGCFG_APPSERVICE__PORT=29317
         '')
-      ];
+      ]
+      ++ lib.optional (bridgeType == "whatsapp") rotationEnv;
       settings = {
         inherit encryption;
+        appservice.as_token = lib.mkIf (bridgeType == "whatsapp") "$AS_TOKEN";
+        appservice.hs_token = lib.mkIf (bridgeType == "whatsapp") "$HS_TOKEN";
         env_config_prefix = lib.mkIf (bridgeType == "telegram") "TGCFG_";
         # A successful ping to 29317 requires the upstream env override.
         appservice.port = lib.mkIf (bridgeType == "telegram") 29316;
@@ -72,10 +76,18 @@ in
       };
     };
 
-    systemd.tmpfiles.rules = lib.optionals (bridgeType == "signal") [
-      "d ${dataDir} 0750 ${unit} ${unit} -"
-      ''f ${dataDir}/signal-registration.yaml 0600 ${unit} ${unit} - {"as_token":"legacy-as-token","hs_token":"legacy-hs-token","sender_localpart":"legacy_sender"}''
-    ];
+    systemd.tmpfiles.rules =
+      lib.optionals (bridgeType == "signal") [
+        "d ${dataDir} 0750 ${unit} ${unit} -"
+        ''f ${dataDir}/signal-registration.yaml 0600 ${unit} ${unit} - {"as_token":"legacy-as-token","hs_token":"legacy-hs-token","sender_localpart":"legacy_sender"}''
+      ]
+      ++ lib.optional (bridgeType == "whatsapp") (
+        "C ${rotationEnv} 0600 root root - "
+        + pkgs.writeText "initial-bridge-tokens" ''
+          AS_TOKEN=
+          HS_TOKEN=
+        ''
+      );
 
     environment.systemPackages = [
       pkgs.curl
@@ -197,5 +209,42 @@ in
           assert registration["as_token"] == as_token
           assert registration["hs_token"] == hs_token
           ping_bridge()
+    ''
+    + lib.optionalString (bridgeType == "whatsapp") ''
+
+      with subtest("failed preparation leaves the last published registration and config intact"):
+          machine.succeed("systemctl stop ${unit}.service")
+          checksum = "sha256sum ${registrationFile} ${dirOf registrationFile}/config.yaml"
+          previous = machine.succeed(checksum)
+          # An incomplete update: the required HS_TOKEN is absent.
+          machine.succeed("echo AS_TOKEN=new-test-as-token > ${rotationEnv}")
+          machine.fail("systemctl restart ${unit}-registration.service")
+          assert machine.succeed(checksum) == previous
+          assert not machine.succeed("find ${dirOf registrationFile} -name '.stage.*' -print").strip()
+          machine.succeed("systemctl is-active matrix-synapse.service")
+
+      with subtest("rotating both tokens reloads the bridge and Synapse"):
+          old_as, old_hs = as_token, hs_token
+          as_token, hs_token = "new-test-as-token", "new-test-hs-token"
+          machine.succeed(f"printf '%s\\n' AS_TOKEN={as_token} HS_TOKEN={hs_token} > ${rotationEnv}")
+          machine.succeed("systemctl restart ${unit}-registration.service")
+          machine.succeed("systemctl restart matrix-synapse.service")
+          machine.succeed("systemctl start ${unit}.service")
+          ping_bridge()
+          assert config_value(".appservice.as_token") == as_token
+          assert config_value(".appservice.hs_token") == hs_token
+
+          def ping_status(url, token):
+              cmd = shlex.join(["curl", "-sS", "-o", "/dev/null", "-w", "%{http_code}",
+                                "-H", f"Authorization: Bearer {token}", "-H", "Content-Type: application/json",
+                                "--data", "{}", url])
+              return machine.succeed(cmd).strip()
+
+          synapse_ping = "http://127.0.0.1:8008/_matrix/client/v1/appservice/${bridgeType}/ping?user_id=" + quote(bot_id, safe="")
+          bridge_ping = "http://127.0.0.1:${appservicePort}/_matrix/app/v1/ping"
+          assert ping_status(synapse_ping, old_as) in ("401", "403")
+          assert ping_status(bridge_ping, hs_token) == "200"
+          assert ping_status(bridge_ping, old_hs) in ("401", "403")
+    ''
     '';
 }
