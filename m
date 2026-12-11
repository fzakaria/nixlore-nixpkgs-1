From: "eymeric" <hatchchien@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/16] nixos/mautrix: fail cleanly on missing registrations
Date: Fri, 11 Dec 2026 22:13:01 +0000
Message-ID: <601053.patch.b5b8690ccc10@nixpkgs.nixlore.dev>
In-Reply-To: <601053@nixpkgs.nixlore.dev>
References: <601053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601053/commits/b5b8690ccc10b63ae27fc6ebef4cce3744f362c9
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode (GPT-6.2 Sol)
---
 .../manual/release-notes/rl-2705.section.md   |  2 +-
 .../services/matrix/mautrix/common.nix        | 12 ++++
 nixos/tests/matrix/mautrix.nix                | 70 ++++++++++++++++++-
 3 files changed, 81 insertions(+), 3 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index d6e47c03e6e7..98fe21c4b5c8 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -48,7 +48,7 @@
   - An explicit `settings.bridge.permissions` replaces the module's default permissions. If you previously added individual users or domains and also want relay access for everyone else, include `"*" = "relay";` explicitly.
   - Secret substitution now fails if a referenced `$VAR` or `${VAR}` environment variable is unset (previously `envsubst` replaced unset variables with an empty string), and `$$` now expands to a literal `$`.
     Substitution applies to string values, not attribute names: replace any variables in keys (such as a homeserver domain in a permissions map) with their actual names. Only `json::` in the configuration template requests JSON parsing; a secret that starts with those characters remains a string.
-  - Registrations now live under `/var/lib/mautrix-registrations/<service>/`. Local Synapse registration follows the new path automatically. If you copy registrations to another homeserver, update your source path to the bridge's `registrationFile`. The registration service imports existing tokens and the sender localpart on first start. Include the new directory in backups.
+  - Registrations now live under `/var/lib/mautrix-registrations/<service>/`. Local Synapse registration follows the new path automatically. Synapse does not start while a managed registration is missing or unreadable; fix the registration service before starting it. If you copy registrations to another homeserver, update your source path to the bridge's `registrationFile`. The registration service imports existing tokens and the sender localpart on first start. Include the new directory in backups.
   - Synapse gets read access to the registration rather than membership in the bridge's data group. Bridge services run with `UMask = "0077"` for new files; permissions on existing databases are unchanged. Registrations default to `rate_limited = false`, configurable via `rateLimited`.
   - All five bridges now bind `127.0.0.1` by default. Discord, Signal and WhatsApp previously listened on wildcard addresses; Telegram also changes port from `8080` to `29317`. If the homeserver or reverse proxy is on another host, explicitly set `settings.appservice.hostname` to a reachable interface and `settings.appservice.address` to the URL the homeserver should use.
   - For `services.mautrix-signal` and `services.mautrix-whatsapp`, `settings.homeserver.address` no longer defaults to `http://localhost:8448`. The modules detect a local Conduit address or a single loopback HTTP client endpoint on a workerless Synapse. For worker deployments, TLS-only or UNIX-socket-only listeners, or multiple candidate endpoints, set the homeserver client API URL explicitly.
diff --git a/nixos/modules/services/matrix/mautrix/common.nix b/nixos/modules/services/matrix/mautrix/common.nix
index b333937b3338..e7751e82bdfe 100644
--- a/nixos/modules/services/matrix/mautrix/common.nix
+++ b/nixos/modules/services/matrix/mautrix/common.nix
@@ -557,6 +557,7 @@ let
             Type = "oneshot";
             RemainAfterExit = true;
             PrivateNetwork = true;
+            PrivateUsers = "full";
             ExecStart = lib.escapeShellArgs [
               (lib.getExe generateRegistration)
               configFile
@@ -640,6 +641,17 @@ let
             matrix-synapse = lib.mkIf (registered != [ ]) {
               wants = map (b: b.registrationUnit) registered;
               after = map (b: b.registrationUnit) registered;
+              # Each bridge module contributes its own condition.
+              serviceConfig.ExecCondition = [
+                (pkgs.writeShellScript "mautrix-check-registrations" ''
+                  for registration in ${lib.escapeShellArgs (map (b: b.registrationFile) registered)}; do
+                    if [ ! -r "$registration" ] || [ ! -s "$registration" ]; then
+                      printf 'Mautrix registration file %s is missing, empty, or unreadable. Check the corresponding registration service before starting Synapse.\n' "$registration" >&2
+                      exit 1
+                    fi
+                  done
+                '')
+              ];
             };
           }
         ]
diff --git a/nixos/tests/matrix/mautrix.nix b/nixos/tests/matrix/mautrix.nix
index e80ec8c889de..866cf6635a37 100644
--- a/nixos/tests/matrix/mautrix.nix
+++ b/nixos/tests/matrix/mautrix.nix
@@ -6,6 +6,7 @@ let
   unit = "mautrix-${bridgeType}";
   dataDir = "/var/lib/${unit}";
   rotationEnv = "/run/${unit}-tokens.env";
+  failureEnv = "/run/${unit}-registration-failure.env";
   encryption = {
     allow = false;
     default = false;
@@ -17,6 +18,15 @@ in
   meta.maintainers = pkgs.${unit}.meta.maintainers;
 
   nodes.machine = {
+    # Signal also runs alongside a second bridge to exercise how their
+    # independent Synapse unit definitions compose.
+    imports = lib.optional (bridgeType == "signal") {
+      services.mautrix-whatsapp = {
+        enable = true;
+        settings.bridge.permissions."@alice:homeserver" = "user";
+      };
+    };
+
     services.matrix-synapse = {
       enable = true;
       settings = {
@@ -55,9 +65,17 @@ in
           TGCFG_APPSERVICE__PORT_FILE=${pkgs.writeText "mautrix-test-port" "29317\n"}
         '')
       ]
-      ++ lib.optional (bridgeType == "whatsapp") rotationEnv;
+      ++ lib.optional (bridgeType == "whatsapp") rotationEnv
+      ++ [ failureEnv ];
       settings = {
         inherit encryption;
+        logging.writers = [
+          {
+            type = "stdout";
+            format = "$FAILURE_SECRET";
+            time_format = " ";
+          }
+        ];
         appservice.as_token = lib.mkIf (bridgeType == "whatsapp") "$AS_TOKEN";
         appservice.hs_token = lib.mkIf (bridgeType == "whatsapp") "$HS_TOKEN";
         env_config_prefix = lib.mkIf (bridgeType == "telegram") "TGCFG_";
@@ -114,7 +132,10 @@ in
           AS_TOKEN=
           HS_TOKEN=
         ''
-      );
+      )
+      ++ [
+        "f ${failureEnv} 0600 root root - FAILURE_SECRET=pretty-colored"
+      ];
 
     environment.systemPackages = [
       pkgs.curl
@@ -132,6 +153,7 @@ in
         else
           toString nodes.machine.services.${unit}.settings.appservice.port;
       registrationFile = nodes.machine.services.${unit}.registrationFile;
+      whatsappRegistration = nodes.machine.services.mautrix-whatsapp.registrationFile;
     in
     ''
       import json
@@ -176,6 +198,7 @@ in
 
       with subtest("systemd sandboxing"):
           assert machine.succeed("systemctl show -p PrivateNetwork --value ${unit}-registration.service").strip() == "yes"
+          machine.succeed("systemctl cat ${unit}-registration.service | grep -q '^PrivateUsers=full$'")
           assert machine.succeed("systemctl show -p PrivateNetwork --value ${unit}.service").strip() == "no"
           registration_hardening = machine.succeed(
               "systemctl show ${unit}-registration.service -p CapabilityBoundingSet -p ProtectProc "
@@ -315,5 +338,48 @@ in
           # A migrated DB with the old config archived starts normally.
           machine.succeed("mv ${dataDir}/config.json /root/ && systemctl start ${unit}.service")
           ping_bridge()
+    ''
+    + ''
+
+      with subtest("a missing first registration fails cleanly"):
+          machine.succeed("systemctl stop ${unit}.service")
+          machine.succeed("systemctl stop matrix-synapse.service")
+          machine.succeed("rm ${registrationFile}")
+          machine.succeed("printf 'UNRELATED=1\\n' > ${failureEnv}")
+          machine.fail("systemctl restart ${unit}-registration.service")
+          machine.fail("test -e ${registrationFile}")
+          machine.succeed("systemctl start matrix-synapse.service")
+          machine.fail("systemctl is-active --quiet matrix-synapse.service")
+          assert machine.succeed("systemctl show -p Result --value matrix-synapse.service").strip() == "exec-condition"
+          machine.succeed(
+              "journalctl -u matrix-synapse.service --no-pager -n 50 "
+              "| grep -Fq 'Mautrix registration file ${registrationFile} is missing, empty, or unreadable.'"
+          )
+          machine.succeed("printf 'FAILURE_SECRET=pretty-colored\\n' > ${failureEnv}")
+          machine.succeed("systemctl restart ${unit}-registration.service")
+          machine.succeed("systemctl start matrix-synapse.service")
+          machine.succeed("systemctl start ${unit}.service")
+          as_token = config_value(".appservice.as_token")
+          ping_bridge()
+    ''
+    + lib.optionalString (bridgeType == "signal") ''
+
+      with subtest("Synapse checks registrations from both bridge modules"):
+          machine.succeed("systemctl stop matrix-synapse.service")
+          machine.succeed("mv ${whatsappRegistration} ${whatsappRegistration}.bak")
+          machine.succeed("systemctl start matrix-synapse.service")
+          assert machine.succeed("systemctl show -p Result --value matrix-synapse.service").strip() == "exec-condition"
+          machine.succeed(
+              "journalctl -u matrix-synapse.service --no-pager -n 50 "
+              "| grep -Fq 'Mautrix registration file ${whatsappRegistration} is missing, empty, or unreadable.'"
+          )
+          machine.succeed("mv ${whatsappRegistration}.bak ${whatsappRegistration}")
+          machine.succeed("systemctl start matrix-synapse.service")
+          ping_bridge()
+          whatsapp_token = machine.succeed("yq -r .as_token ${whatsappRegistration}").strip()
+          machine.wait_until_succeeds(api_command(
+              "POST", "v1/appservice/whatsapp/ping?user_id=" + quote("@whatsappbot:homeserver", safe=""),
+              {}, whatsapp_token,
+          ))
     '';
 }
