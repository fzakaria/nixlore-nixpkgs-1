From: "eymeric" <hatchchien@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/16] nixos/mautrix: validate registration credentials and legacy sender
Date: Fri, 11 Dec 2026 22:13:02 +0000
Message-ID: <601053.patch.f3ca4e44e701@nixpkgs.nixlore.dev>
In-Reply-To: <601053@nixpkgs.nixlore.dev>
References: <601053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601053/commits/f3ca4e44e701c03db8d0325ea1e90d587e7600a7
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode (GPT-6.2 Sol)
---
 .../manual/release-notes/rl-2705.section.md   |  4 +-
 .../services/matrix/mautrix/common.nix        | 28 ++++++-
 .../matrix/mautrix/generate-registration.sh   | 15 +++-
 .../matrix/mautrix/substitute-config.py       | 84 +++++++++++++++----
 nixos/tests/matrix/mautrix.nix                | 55 ++++++++++++
 5 files changed, 168 insertions(+), 18 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 98fe21c4b5c8..182c963b120b 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -48,7 +48,9 @@
   - An explicit `settings.bridge.permissions` replaces the module's default permissions. If you previously added individual users or domains and also want relay access for everyone else, include `"*" = "relay";` explicitly.
   - Secret substitution now fails if a referenced `$VAR` or `${VAR}` environment variable is unset (previously `envsubst` replaced unset variables with an empty string), and `$$` now expands to a literal `$`.
     Substitution applies to string values, not attribute names: replace any variables in keys (such as a homeserver domain in a permissions map) with their actual names. Only `json::` in the configuration template requests JSON parsing; a secret that starts with those characters remains a string.
-  - Registrations now live under `/var/lib/mautrix-registrations/<service>/`. Local Synapse registration follows the new path automatically. Synapse does not start while a managed registration is missing or unreadable; fix the registration service before starting it. If you copy registrations to another homeserver, update your source path to the bridge's `registrationFile`. The registration service imports existing tokens and the sender localpart on first start. Include the new directory in backups.
+  - Registrations now live under `/var/lib/mautrix-registrations/<service>/`. Local Synapse registration follows the new path automatically. Synapse does not start while a managed registration is missing, empty, or unreadable; fix the registration service before starting it. If you copy registrations to another homeserver, update your source path to the bridge's `registrationFile`. Include the new directory in backups.
+    The registration service imports existing tokens on first start, but does not trust the old file to select a Matrix sender identity. To retain an existing sender, set `legacySenderLocalpart` to the `sender_localpart` from a trusted copy of the old registration before the first start. Rotate the tokens if the old registration may have been exposed.
+    Set `settings.appservice.as_token` and `settings.appservice.hs_token` using explicit environment substitution rather than native environment overrides.
   - Synapse gets read access to the registration rather than membership in the bridge's data group. Bridge services run with `UMask = "0077"` for new files; permissions on existing databases are unchanged. Registrations default to `rate_limited = false`, configurable via `rateLimited`.
   - All five bridges now bind `127.0.0.1` by default. Discord, Signal and WhatsApp previously listened on wildcard addresses; Telegram also changes port from `8080` to `29317`. If the homeserver or reverse proxy is on another host, explicitly set `settings.appservice.hostname` to a reachable interface and `settings.appservice.address` to the URL the homeserver should use.
   - For `services.mautrix-signal` and `services.mautrix-whatsapp`, `settings.homeserver.address` no longer defaults to `http://localhost:8448`. The modules detect a local Conduit address or a single loopback HTTP client endpoint on a workerless Synapse. For worker deployments, TLS-only or UNIX-socket-only listeners, or multiple candidate endpoints, set the homeserver client API URL explicitly.
diff --git a/nixos/modules/services/matrix/mautrix/common.nix b/nixos/modules/services/matrix/mautrix/common.nix
index e7751e82bdfe..35192c319fac 100644
--- a/nixos/modules/services/matrix/mautrix/common.nix
+++ b/nixos/modules/services/matrix/mautrix/common.nix
@@ -239,6 +239,18 @@ let
         description = "Generated application-service registration file to install on the homeserver.";
       };
 
+      legacySenderLocalpart = lib.mkOption {
+        type = lib.types.nullOr (lib.types.strMatching "[a-zA-Z0-9._~/-]+");
+        default = null;
+        description = ''
+          A verified `sender_localpart` to retain when importing a legacy
+          appservice registration. Set this only if you know the original
+          sender from a trusted copy of the registration. The import fails if
+          the legacy value does not match. By default, the first generated
+          registration has a fresh sender; subsequent generations retain it.
+        '';
+      };
+
       serviceUnit = lib.mkOption {
         type = lib.types.str;
         readOnly = true;
@@ -305,6 +317,9 @@ let
           distinct prefix such as `"BRIDGECFG_"`. For example,
           `BRIDGECFG_APPSERVICE__PORT` then sets `appservice.port`. The bridge
           interprets every variable with that prefix as a configuration key.
+          Native overrides for `appservice.as_token` and `appservice.hs_token`
+          (including the `_FILE` form) are not supported. Use substitution for
+          these tokens so Synapse and the bridge use the same credentials.
           This opt-in also loads the entire environment file into the bridge
           process, where its children can inherit it. Prefer substitution if you
           do not need native overrides.
@@ -450,13 +465,15 @@ let
         }
         {
           assertion =
-            !(bridgeCfg.settings.public_media.enabled or false)
+            useNativeEnvironment
+            || !(bridgeCfg.settings.public_media.enabled or false)
             || (bridgeCfg.settings.public_media.signing_key or "") != "";
           message = "${optionPath}.settings.public_media.signing_key must be configured when public_media is enabled.";
         }
         {
           assertion =
-            !(bridgeCfg.settings.direct_media.enabled or false)
+            useNativeEnvironment
+            || !(bridgeCfg.settings.direct_media.enabled or false)
             || (bridgeCfg.settings.direct_media.server_key or "") != "";
           message = "${optionPath}.settings.direct_media.server_key must be configured when direct_media is enabled.";
         }
@@ -568,6 +585,7 @@ let
               (lib.boolToString bridgeCfg.rateLimited)
               "/run/${importUnit}/registration.yaml"
               registrar
+              (if bridgeCfg.legacySenderLocalpart == null then "" else bridgeCfg.legacySenderLocalpart)
             ];
           };
         };
@@ -596,6 +614,12 @@ let
               printf '%s\n' ${lib.escapeShellArg "Use a real directory owned by ${unit} for dataDir: ${dataDir}"} >&2
               exit 1
             fi
+          ''
+          + lib.optionalString useNativeEnvironment ''
+            ${lib.getExe pkgs.yq} -c . ${lib.escapeShellArg "${registrationDir}/config.yaml"} \
+              | ${lib.getExe substituteConfig} --validate ${lib.escapeShellArg schema}
+          ''
+          + ''
             install -m0600 ${lib.escapeShellArg "${registrationDir}/config.yaml"} config.yaml.new
             mv -T config.yaml.new config.yaml
           '';
diff --git a/nixos/modules/services/matrix/mautrix/generate-registration.sh b/nixos/modules/services/matrix/mautrix/generate-registration.sh
index 851e99ee3cea..2420fcde83ce 100644
--- a/nixos/modules/services/matrix/mautrix/generate-registration.sh
+++ b/nixos/modules/services/matrix/mautrix/generate-registration.sh
@@ -6,6 +6,7 @@ secret_prefix="$5"
 rate_limited="$6"
 legacy_registration="$7"
 registration_group="$8"
+legacy_sender="$9"
 
 umask 0077
 state_dir=$PWD
@@ -29,11 +30,22 @@ mv config.yaml.tmp config.yaml
 
 # Explicit tokens take precedence; otherwise retain the existing registration.
 previous_registration=$registration_file
+keep_sender=true
 if [ ! -f "$previous_registration" ]; then
   previous_registration=$legacy_registration
+  # A daemon-writable legacy file is not authoritative for Matrix identity.
+  keep_sender=false
 fi
 if [ -f "$previous_registration" ]; then
   cp "$previous_registration" registration.yaml.old
+  if [ "$keep_sender" = false ] && [ -n "$legacy_sender" ]; then
+    # shellcheck disable=SC2016
+    if ! yq -se --arg sender "$legacy_sender" 'length == 1 and .[0].sender_localpart == $sender' registration.yaml.old >/dev/null; then
+      echo "Legacy registration sender does not match legacySenderLocalpart" >&2
+      exit 1
+    fi
+    keep_sender=true
+  fi
   # shellcheck disable=SC2016
   yq -sY '
     def configured: . != null and . != "" and . != "generate"
@@ -53,13 +65,14 @@ cp config.yaml config-registration.yaml
   --config=config-registration.yaml --registration=registration.yaml.new
 # shellcheck disable=SC2016
 yq -sY \
+  --argjson keep_sender "$keep_sender" \
   --argjson rate_limited "$rate_limited" '
   def configured: . != null and . != "" and . != "generate"
     and . != "This value is generated when generating the registration";
   .[0] as $config | .[1] as $new_reg | .[2] as $old_reg | $new_reg
   | if ($config.appservice.as_token | configured) then .as_token = $config.appservice.as_token else . end
   | if ($config.appservice.hs_token | configured) then .hs_token = $config.appservice.hs_token else . end
-  | if ($old_reg | type == "object" and has("sender_localpart")) then .sender_localpart = $old_reg.sender_localpart else . end
+  | if $keep_sender and ($old_reg.sender_localpart | type == "string" and length > 0) then .sender_localpart = $old_reg.sender_localpart else . end
   | .rate_limited = $rate_limited
 ' config.yaml registration.yaml.new registration.yaml.old > registration.yaml.tmp
 yq -sY '
diff --git a/nixos/modules/services/matrix/mautrix/substitute-config.py b/nixos/modules/services/matrix/mautrix/substitute-config.py
index 0f5cb07427a7..db2c72198fcf 100644
--- a/nixos/modules/services/matrix/mautrix/substitute-config.py
+++ b/nixos/modules/services/matrix/mautrix/substitute-config.py
@@ -33,17 +33,73 @@ def walk(n):
     return n
 
 
-with open(sys.argv[1]) as f:
-    data = walk(json.load(f))
-
-# Native env overrides are applied by the upstream binary after substitution.
-if sys.argv[3] == "bridgev2" and not data.get("env_config_prefix"):
-    encryption = data.get("encryption", {})
-    key = encryption.get("pickle_key")
-    if encryption.get("allow") and (
-        not isinstance(key, str) or key in ("", "generate")
-    ):
-        sys.exit("Set a persistent encryption.pickle_key for encrypted rooms")
-
-with open(sys.argv[2], "w") as f:
-    json.dump(data, f)
+def validate(data, schema):
+    protected = ("appservice.as_token", "appservice.hs_token")
+    keys = (
+        ("encryption", "allow", "pickle_key"),
+        ("public_media", "enabled", "signing_key"),
+        ("direct_media", "enabled", "server_key"),
+    )
+    checked = {
+        f"{section}.{field}" for section, *fields in keys for field in fields
+    }
+    overrides = {}
+    prefix = data.get("env_config_prefix") if schema == "bridgev2" else None
+    if prefix:
+        if not isinstance(prefix, str):
+            sys.exit("env_config_prefix must be a string")
+        for name, value in os.environ.items():
+            if not name.startswith(prefix):
+                continue
+            key = name[len(prefix):]
+            from_file = key.endswith("_FILE")
+            key = key.removesuffix("_FILE").lower()
+            if "." not in key:
+                key = key.replace("__", ".")
+            if key in protected:
+                sys.exit(
+                    f"Native override {name} is not supported. "
+                    f"Reference an environment variable in settings.{key}."
+                )
+            if key in checked:
+                if key in overrides:
+                    sys.exit(f"Multiple native overrides for {key}")
+                if from_file:
+                    try:
+                        with open(value) as f:
+                            value = f.read().strip()
+                    except (OSError, UnicodeError):
+                        sys.exit(f"Cannot read the file referenced by {name}")
+                overrides[key] = value
+
+    def effective(section, field):
+        return overrides.get(
+            f"{section}.{field}", data.get(section, {}).get(field)
+        )
+
+    def enabled(section, field):
+        value = effective(section, field)
+        if value is True or value in ("1", "t", "T", "TRUE", "true", "True"):
+            return True
+        if value is None or value is False or value in (
+            "0", "f", "F", "FALSE", "false", "False"
+        ):
+            return False
+        sys.exit(f"{section}.{field} must be a boolean")
+
+    if schema == "bridgev2":
+        for section, flag, field in keys:
+            if enabled(section, flag):
+                key = effective(section, field)
+                if not isinstance(key, str) or not key or key == "generate":
+                    sys.exit(f"Set a persistent {section}.{field}")
+
+
+if sys.argv[1] == "--validate":
+    validate(json.load(sys.stdin), sys.argv[2])
+else:
+    with open(sys.argv[1]) as f:
+        data = walk(json.load(f))
+    validate(data, sys.argv[3])
+    with open(sys.argv[2], "w") as f:
+        json.dump(data, f)
diff --git a/nixos/tests/matrix/mautrix.nix b/nixos/tests/matrix/mautrix.nix
index 866cf6635a37..e0a890125163 100644
--- a/nixos/tests/matrix/mautrix.nix
+++ b/nixos/tests/matrix/mautrix.nix
@@ -7,6 +7,7 @@ let
   dataDir = "/var/lib/${unit}";
   rotationEnv = "/run/${unit}-tokens.env";
   failureEnv = "/run/${unit}-registration-failure.env";
+  nativeEnv = "/run/${unit}-native.env";
   encryption = {
     allow = false;
     default = false;
@@ -63,10 +64,13 @@ in
           TELEGRAM_API_ID=123456
           TELEGRAM_API_HASH=0123456789abcdef0123456789abcdef
           TGCFG_APPSERVICE__PORT_FILE=${pkgs.writeText "mautrix-test-port" "29317\n"}
+          MEDIA_KEY=
         '')
       ]
       ++ lib.optional (bridgeType == "whatsapp") rotationEnv
+      ++ lib.optional (bridgeType == "telegram") nativeEnv
       ++ [ failureEnv ];
+      legacySenderLocalpart = lib.mkIf (bridgeType == "signal") "legacy_sender";
       settings = {
         inherit encryption;
         logging.writers = [
@@ -79,6 +83,10 @@ in
         appservice.as_token = lib.mkIf (bridgeType == "whatsapp") "$AS_TOKEN";
         appservice.hs_token = lib.mkIf (bridgeType == "whatsapp") "$HS_TOKEN";
         env_config_prefix = lib.mkIf (bridgeType == "telegram") "TGCFG_";
+        public_media = lib.mkIf (bridgeType == "telegram") {
+          enabled = "json::$MEDIA_ENABLED";
+          signing_key = "$MEDIA_KEY";
+        };
         # A successful ping to 29317 requires the upstream env override.
         appservice.port = lib.mkIf (bridgeType == "telegram") 29316;
         appservice.address = lib.mkIf (bridgeType == "telegram") "http://127.0.0.1:29317";
@@ -125,6 +133,8 @@ in
       lib.optionals (bridgeType == "signal") [
         "d ${dataDir} 0750 ${unit} ${unit} -"
         ''f ${dataDir}/signal-registration.yaml 0600 ${unit} ${unit} - {"as_token":"legacy-as-token","hs_token":"legacy-hs-token","sender_localpart":"legacy_sender"}''
+        "d /var/lib/mautrix-whatsapp 0750 mautrix-whatsapp mautrix-whatsapp -"
+        ''f /var/lib/mautrix-whatsapp/whatsapp-registration.yaml 0600 mautrix-whatsapp mautrix-whatsapp - {"as_token":"legacy-whatsapp-as","hs_token":"legacy-whatsapp-hs","sender_localpart":"unverified_sender"}''
       ]
       ++ lib.optional (bridgeType == "whatsapp") (
         "C ${rotationEnv} 0600 root root - "
@@ -133,6 +143,7 @@ in
           HS_TOKEN=
         ''
       )
+      ++ lib.optional (bridgeType == "telegram") "f ${nativeEnv} 0600 root root - MEDIA_ENABLED=false"
       ++ [
         "f ${failureEnv} 0600 root root - FAILURE_SECRET=pretty-colored"
       ];
@@ -234,6 +245,9 @@ in
           if "${bridgeType}" == "signal":
               assert (as_token, hs_token) == ("legacy-as-token", "legacy-hs-token")
               assert registration["sender_localpart"] == "legacy_sender"
+              second_registration = json.loads(machine.succeed("yq . ${whatsappRegistration}"))
+              assert second_registration["sender_localpart"] != "unverified_sender"
+              assert second_registration["as_token"] == "legacy-whatsapp-as"
           assert registration["rate_limited"] is False
           assert config_value(".homeserver.domain") == "homeserver"
           assert config_value(".homeserver.address") == "http://127.0.0.1:8008"
@@ -328,6 +342,39 @@ in
     ''
     + lib.optionalString (bridgeType == "telegram") ''
 
+      with subtest("reject token overrides and empty media keys without publishing"):
+          checksum = "sha256sum ${registrationFile} ${dirOf registrationFile}/config.yaml"
+          previous = machine.succeed(checksum)
+          machine.succeed("systemctl stop ${unit}.service")
+          for assignment in [
+              "TGCFG_APPSERVICE__AS_TOKEN=wrong-token",
+              "TGCFG_APPSERVICE__HS_TOKEN_FILE=/unused",
+          ]:
+              # Each iteration deliberately fails two units. Clear their start
+              # counters so a fast VM exercises the validator, not rate limits.
+              machine.succeed("systemctl stop ${unit}.service")
+              machine.succeed("systemctl reset-failed ${unit}.service ${unit}-registration.service")
+              machine.succeed(shlex.join(["printf", "%s\\n", "MEDIA_ENABLED=false", assignment]) + " > ${nativeEnv}")
+              # Starting the daemon alone must also fail against a previously
+              # generated registration if the environment file changed.
+              machine.fail("systemctl start ${unit}.service")
+              machine.fail("systemctl restart ${unit}-registration.service")
+              expected = shlex.quote(f"Native override {assignment.split('=', 1)[0]} is not supported")
+              for service in ("${unit}.service", "${unit}-registration.service"):
+                  machine.succeed(f"journalctl -u {service} -n 25 --no-pager | grep -Fq {expected}")
+              assert machine.succeed(checksum) == previous
+              machine.succeed("printf 'MEDIA_ENABLED=false\\n' > ${nativeEnv}")
+              machine.succeed("systemctl start ${unit}-registration.service")
+          machine.succeed("printf 'MEDIA_ENABLED=true\\n' > ${nativeEnv}")
+          machine.succeed("systemctl reset-failed ${unit}-registration.service")
+          machine.fail("systemctl restart ${unit}-registration.service")
+          machine.succeed("journalctl -u ${unit}-registration.service -n 25 --no-pager | grep -q 'Set a persistent public_media.signing_key'")
+          assert machine.succeed(checksum) == previous
+          machine.succeed("printf 'MEDIA_ENABLED=false\\n' > ${nativeEnv}")
+          machine.succeed("systemctl start ${unit}-registration.service")
+          machine.succeed("systemctl start ${unit}.service")
+          ping_bridge()
+
       with subtest("a legacy NixOS installation is stopped before opening the database"):
           machine.succeed("systemctl stop ${unit}.service")
           before = machine.succeed("sha256sum ${dataDir}/${unit}.db")
@@ -356,6 +403,14 @@ in
               "| grep -Fq 'Mautrix registration file ${registrationFile} is missing, empty, or unreadable.'"
           )
           machine.succeed("printf 'FAILURE_SECRET=pretty-colored\\n' > ${failureEnv}")
+          if "${bridgeType}" == "signal":
+              imported = "/run/${unit}-import-registration/registration.yaml"
+              machine.succeed(f"cp -p {imported} {imported}.verified")
+              machine.succeed(f"""yq -Y '.sender_localpart = "different_sender"' {imported}.verified > {imported}""")
+              machine.fail("systemctl restart ${unit}-registration.service")
+              machine.fail("test -e ${registrationFile}")
+              machine.succeed("journalctl -u ${unit}-registration.service -n 25 --no-pager | grep -q 'does not match legacySenderLocalpart'")
+              machine.succeed(f"mv {imported}.verified {imported}")
           machine.succeed("systemctl restart ${unit}-registration.service")
           machine.succeed("systemctl start matrix-synapse.service")
           machine.succeed("systemctl start ${unit}.service")
