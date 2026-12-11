From: "eymeric" <hatchchien@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/16] nixos/mautrix: require persistent encryption keys
Date: Fri, 11 Dec 2026 22:12:56 +0000
Message-ID: <601053.patch.6eb584b836cd@nixpkgs.nixlore.dev>
In-Reply-To: <601053@nixpkgs.nixlore.dev>
References: <601053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601053/commits/6eb584b836cdbf13da501b3ac1661c6ca34b8d6a
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: opencode (GPT-6.1 Sol)
Assisted-by: Antigravity (Gemini 4 Neon)
Assisted-by: OpenCode (GPT-6.2 Sol)
---
 nixos/doc/manual/redirects.json               |   3 +
 .../services/matrix/mautrix/common.nix        |  21 +++
 .../matrix/mautrix/generate-registration.sh   |   2 +-
 nixos/modules/services/matrix/mautrix/meta.md |  29 ++++
 .../modules/services/matrix/mautrix/meta.nix  | 125 +++++++++---------
 .../matrix/mautrix/substitute-config.py       |  15 ++-
 nixos/tests/matrix/mautrix-meta-postgres.nix  |   7 +-
 nixos/tests/matrix/mautrix-meta-sqlite.nix    |  12 +-
 8 files changed, 141 insertions(+), 73 deletions(-)
 create mode 100644 nixos/modules/services/matrix/mautrix/meta.md

diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
index 55f544972dc5..d005f9be06c0 100644
--- a/nixos/doc/manual/redirects.json
+++ b/nixos/doc/manual/redirects.json
@@ -1659,6 +1659,9 @@
   "module-services-mjolnir-matrix-synapse-antispam": [
     "index.html#module-services-mjolnir-matrix-synapse-antispam"
   ],
+  "module-services-mautrix-meta": [
+    "index.html#module-services-mautrix-meta"
+  ],
   "module-services-mautrix-signal": [
     "index.html#module-services-mautrix-signal"
   ],
diff --git a/nixos/modules/services/matrix/mautrix/common.nix b/nixos/modules/services/matrix/mautrix/common.nix
index e5415c17f48d..ae5cd3c6b145 100644
--- a/nixos/modules/services/matrix/mautrix/common.nix
+++ b/nixos/modules/services/matrix/mautrix/common.nix
@@ -389,6 +389,27 @@ let
       registerToSynapse = bridgeCfg.registerToSynapse && nixosConfig.services.matrix-synapse.enable;
 
       assertions = [
+        {
+          assertion =
+            schema != "bridgev2"
+            || (bridgeCfg.settings.encryption.allow or false) != true
+            || useNativeEnvironment
+            || (
+              builtins.isString bridgeCfg.settings.encryption.pickle_key
+              && !(lib.elem bridgeCfg.settings.encryption.pickle_key [
+                ""
+                "generate"
+              ])
+            );
+          message =
+            "${optionPath}: encrypted bridges require a persistent settings.encryption.pickle_key. Reference a secret from environmentFiles; for an existing database, reuse the original key."
+            +
+              lib.optionalString (registrationName == "meta")
+                " If this instance used the old Meta module default, reuse \"mautrix.bridge.e2ee\" for that existing database only."
+            +
+              lib.optionalString (registrationName == "telegram")
+                " If you migrated from Python, use the key in the configuration written by the intermediate Go release.";
+        }
         {
           assertion = builtins.match "[a-zA-Z0-9_-]+" unit != null && builtins.stringLength unit <= 31;
           message = "${optionPath}: service/user name '${unit}' must be a valid system user name (at most 31 characters).";
diff --git a/nixos/modules/services/matrix/mautrix/generate-registration.sh b/nixos/modules/services/matrix/mautrix/generate-registration.sh
index f697839de039..851e99ee3cea 100644
--- a/nixos/modules/services/matrix/mautrix/generate-registration.sh
+++ b/nixos/modules/services/matrix/mautrix/generate-registration.sh
@@ -12,7 +12,7 @@ state_dir=$PWD
 stage=$(mktemp -d "$state_dir/.stage.XXXXXXXX")
 trap 'rm -rf -- "$stage"' EXIT
 cd "$stage"
-mautrix-substitute-config "$config_template" config.yaml.tmp
+mautrix-substitute-config "$config_template" config.yaml.tmp "$schema"
 mv config.yaml.tmp config.yaml
 
 # Keep the common secret interface independent of the upstream schema.
diff --git a/nixos/modules/services/matrix/mautrix/meta.md b/nixos/modules/services/matrix/mautrix/meta.md
new file mode 100644
index 000000000000..5c2c48ba2359
--- /dev/null
+++ b/nixos/modules/services/matrix/mautrix/meta.md
@@ -0,0 +1,29 @@
+# Mautrix-Meta {#module-services-mautrix-meta}
+
+Enable the built-in `facebook` or `instagram` instance and grant access to the
+Matrix users who will use it:
+
+```nix
+{
+  services.mautrix-meta.instances.facebook = {
+    enable = true;
+    environmentFiles = [ "/etc/mautrix/facebook.env" ];
+    settings = {
+      bridge.permissions."@alice:example.org" = "user";
+      encryption.pickle_key = "$PICKLE_KEY";
+    };
+  };
+}
+```
+
+Create the environment file yourself or use the path from your secret manager.
+For a new instance, generate `PICKLE_KEY` once, for example with `openssl rand
+-hex 32`, and back up the key with the database. Keep a separate key per
+instance.
+
+When migrating an existing encrypted instance, reuse its exact key. If the
+instance used the old module default, that value is `mautrix.bridge.e2ee`.
+Changing the configured key does not re-encrypt stored sessions.
+
+See the [upstream bridge documentation](https://docs.mau.fi/bridges/go/meta/index.html)
+for account setup and network modes.
diff --git a/nixos/modules/services/matrix/mautrix/meta.nix b/nixos/modules/services/matrix/mautrix/meta.nix
index 3a608ff9405f..2265b2f08ea7 100644
--- a/nixos/modules/services/matrix/mautrix/meta.nix
+++ b/nixos/modules/services/matrix/mautrix/meta.nix
@@ -58,9 +58,6 @@ in
                     allow = true;
                     default = true;
                     require = true;
-                    # Retain the legacy migration key: changing it makes existing databases unreadable.
-                    # For new installations, override this with a random key via environmentFiles.
-                    pickle_key = "mautrix.bridge.e2ee";
                     delete_keys = {
                       dont_store_outbound = true;
                       ratchet_on_decrypt = true;
@@ -86,6 +83,10 @@ in
 
                   Secret tokens should be specified using {option}`environmentFiles`
                   instead of this world-readable attribute set.
+                  For a new encrypted instance, supply a random, persistent
+                  `encryption.pickle_key` and back it up with the database.
+                  For an existing instance, reuse its exact key: the old module
+                  defaulted to `mautrix.bridge.e2ee` unless overridden.
                 '';
                 settingsDefaultText = lib.literalMD ''
                   Default `sqlite3-fk-wal` database under `dataDir`, appservice listening on
@@ -109,7 +110,9 @@ in
         {
           facebook = {
             enable = true;
+            environmentFiles = [ "/run/secrets/facebook-bridge.env" ];
             settings = {
+              encryption.pickle_key = "$PICKLE_KEY";
               homeserver.domain = "example.com";
               bridge.permissions."@admin:example.com" = "admin";
             };
@@ -117,7 +120,9 @@ in
 
           instagram = {
             enable = true;
+            environmentFiles = [ "/run/secrets/instagram-bridge.env" ];
             settings = {
+              encryption.pickle_key = "$PICKLE_KEY";
               homeserver.domain = "example.com";
               bridge.permissions."@admin:example.com" = "admin";
             };
@@ -125,7 +130,9 @@ in
 
           messenger = {
             enable = true;
+            environmentFiles = [ "/run/secrets/messenger-bridge.env" ];
             settings = {
+              encryption.pickle_key = "$PICKLE_KEY";
               network.mode = "messenger";
               homeserver.domain = "example.com";
               bridge.permissions."@admin:example.com" = "admin";
@@ -146,66 +153,53 @@ in
 
   config = lib.mkMerge [
     (lib.mkIf (enabledInstances != { }) (
-      lib.mkMerge [
-        (common.mkBridgesConfig (
-          lib.mapAttrsToList (
-            name: instanceCfg:
-            instanceBase name
-            // {
-              bridgeCfg = instanceCfg;
-              executable = executableForMode instanceCfg.settings.network.mode;
-              description = "Mautrix-Meta bridge (${name})";
-              optionPath = "services.mautrix-meta.instances.${name}";
-              memoryDenyWriteExecute = true;
-              extraAssertions = [
-                {
-                  assertion = builtins.elem instanceCfg.settings.network.mode [
-                    "facebook"
-                    "facebook-tor"
-                    "messenger"
-                    "instagram"
-                  ];
-                  message = ''
-                    The option `services.mautrix-meta.instances.${name}.settings.network.mode` has to be set
-                    to one of: facebook, facebook-tor, messenger, instagram.
-                  '';
-                }
-                {
-                  assertion = instanceCfg.settings.appservice.id or "" != "";
-                  message = "The option `services.mautrix-meta.instances.${name}.settings.appservice.id` has to be set.";
-                }
-                {
-                  assertion = instanceCfg.settings.appservice.bot.username or "" != "";
-                  message = "The option `services.mautrix-meta.instances.${name}.settings.appservice.bot.username` has to be set.";
-                }
-                {
-                  assertion = !(instanceCfg.settings ? bridge.disable_xma);
-                  message = "services.mautrix-meta.instances.${name}: 'bridge.disable_xma' has been moved to 'network.disable_xma_always'.";
-                }
-                {
-                  assertion = !(instanceCfg.settings ? bridge.displayname_template);
-                  message = "services.mautrix-meta.instances.${name}: 'bridge.displayname_template' has been moved to 'network.displayname_template'.";
-                }
-                {
-                  assertion = !(instanceCfg.settings ? meta);
-                  message = "services.mautrix-meta.instances.${name}: 'meta' has been moved to 'network'.";
-                }
-              ];
-            }
-          ) enabledInstances
-        ))
-        {
-          assertions = [
-            {
-              assertion =
-                lib.length (
-                  lib.unique (lib.mapAttrsToList (_: i: common.resolveDataDir i.dataDir) enabledInstances)
-                ) == lib.length (builtins.attrNames enabledInstances);
-              message = "services.mautrix-meta.instances must have separate data directories.";
-            }
-          ];
-        }
-      ]
+      common.mkBridgesConfig (
+        lib.mapAttrsToList (
+          name: instanceCfg:
+          instanceBase name
+          // {
+            bridgeCfg = instanceCfg;
+            executable = executableForMode instanceCfg.settings.network.mode;
+            description = "Mautrix-Meta bridge (${name})";
+            optionPath = "services.mautrix-meta.instances.${name}";
+            memoryDenyWriteExecute = true;
+            extraAssertions = [
+              {
+                assertion = builtins.elem instanceCfg.settings.network.mode [
+                  "facebook"
+                  "facebook-tor"
+                  "messenger"
+                  "instagram"
+                ];
+                message = ''
+                  The option `services.mautrix-meta.instances.${name}.settings.network.mode` has to be set
+                  to one of: facebook, facebook-tor, messenger, instagram.
+                '';
+              }
+              {
+                assertion = instanceCfg.settings.appservice.id or "" != "";
+                message = "The option `services.mautrix-meta.instances.${name}.settings.appservice.id` has to be set.";
+              }
+              {
+                assertion = instanceCfg.settings.appservice.bot.username or "" != "";
+                message = "The option `services.mautrix-meta.instances.${name}.settings.appservice.bot.username` has to be set.";
+              }
+              {
+                assertion = !(instanceCfg.settings ? bridge.disable_xma);
+                message = "services.mautrix-meta.instances.${name}: 'bridge.disable_xma' has been moved to 'network.disable_xma_always'.";
+              }
+              {
+                assertion = !(instanceCfg.settings ? bridge.displayname_template);
+                message = "services.mautrix-meta.instances.${name}: 'bridge.displayname_template' has been moved to 'network.displayname_template'.";
+              }
+              {
+                assertion = !(instanceCfg.settings ? meta);
+                message = "services.mautrix-meta.instances.${name}: 'meta' has been moved to 'network'.";
+              }
+            ];
+          }
+        ) enabledInstances
+      )
     ))
     {
       services.mautrix-meta.instances =
@@ -243,5 +237,8 @@ in
     }
   ];
 
-  meta.maintainers = [ ];
+  meta = {
+    doc = ./meta.md;
+    maintainers = [ lib.maintainers.eymeric ];
+  };
 }
diff --git a/nixos/modules/services/matrix/mautrix/substitute-config.py b/nixos/modules/services/matrix/mautrix/substitute-config.py
index 39f98557a0fa..0f5cb07427a7 100644
--- a/nixos/modules/services/matrix/mautrix/substitute-config.py
+++ b/nixos/modules/services/matrix/mautrix/substitute-config.py
@@ -27,14 +27,23 @@ def walk(n):
         return [walk(v) for v in n]
     if isinstance(n, str):
         res = VAR_RE.sub(sub, n)
-        if res.startswith("json::"):
+        if n.startswith("json::"):
             return json.loads(res[6:])
         return res
     return n
 
 
 with open(sys.argv[1]) as f:
-    data = json.load(f)
+    data = walk(json.load(f))
+
+# Native env overrides are applied by the upstream binary after substitution.
+if sys.argv[3] == "bridgev2" and not data.get("env_config_prefix"):
+    encryption = data.get("encryption", {})
+    key = encryption.get("pickle_key")
+    if encryption.get("allow") and (
+        not isinstance(key, str) or key in ("", "generate")
+    ):
+        sys.exit("Set a persistent encryption.pickle_key for encrypted rooms")
 
 with open(sys.argv[2], "w") as f:
-    json.dump(walk(data), f)
+    json.dump(data, f)
diff --git a/nixos/tests/matrix/mautrix-meta-postgres.nix b/nixos/tests/matrix/mautrix-meta-postgres.nix
index d854daeafde8..ac330b3a9115 100644
--- a/nixos/tests/matrix/mautrix-meta-postgres.nix
+++ b/nixos/tests/matrix/mautrix-meta-postgres.nix
@@ -10,7 +10,7 @@ let
 in
 {
   name = "mautrix-meta-postgres";
-  meta.maintainers = pkgs.mautrix-meta.meta.maintainers;
+  meta.maintainers = pkgs.mautrix-meta.meta.maintainers ++ [ pkgs.lib.maintainers.eymeric ];
 
   nodes = {
     server =
@@ -32,8 +32,9 @@ in
         };
 
         systemd.services.mautrix-meta-instagram = {
-          wants = [ "postgres.service" ];
-          after = [ "postgres.service" ];
+          # The test database and its owner are created by the setup unit.
+          requires = [ "postgresql-setup.service" ];
+          after = [ "postgresql-setup.service" ];
         };
 
         services.matrix-synapse = {
diff --git a/nixos/tests/matrix/mautrix-meta-sqlite.nix b/nixos/tests/matrix/mautrix-meta-sqlite.nix
index df9ac15d62fc..5d4415600d23 100644
--- a/nixos/tests/matrix/mautrix-meta-sqlite.nix
+++ b/nixos/tests/matrix/mautrix-meta-sqlite.nix
@@ -8,7 +8,7 @@ let
 in
 {
   name = "mautrix-meta-sqlite";
-  meta.maintainers = pkgs.mautrix-meta.meta.maintainers;
+  meta.maintainers = pkgs.mautrix-meta.meta.maintainers ++ [ pkgs.lib.maintainers.eymeric ];
 
   nodes = {
     server =
@@ -50,6 +50,11 @@ in
 
         services.mautrix-meta.instances.facebook = {
           enable = true;
+          environmentFiles = [
+            (pkgs.writeText "facebook-test.env" ''
+              PICKLE_KEY=json::test-only-facebook-key
+            '')
+          ];
 
           settings = {
             homeserver = {
@@ -67,7 +72,8 @@ in
             };
 
             encryption = {
-              allow = false;
+              allow = true;
+              pickle_key = "$PICKLE_KEY";
               default = false;
               require = false;
             };
@@ -251,11 +257,13 @@ in
         assert generated_as_token_facebook == generated_as_token_facebook_registration, f"as_token should be the same in registration ({generated_as_token_facebook_registration}) and configuration ({generated_as_token_facebook}) files"
         assert generated_hs_token_facebook == generated_hs_token_facebook_registration, f"hs_token should be the same in registration ({generated_hs_token_facebook_registration}) and configuration ({generated_hs_token_facebook}) files"
 
+        server.systemctl("restart mautrix-meta-facebook-registration")
         server.systemctl("restart mautrix-meta-facebook")
         server.systemctl("restart mautrix-meta-instagram")
 
         server.wait_for_open_port(8009)
         server.wait_for_open_port(8010)
+        server.succeed(f"""${pkgs.yq}/bin/yq -e '.encryption.pickle_key == "json::test-only-facebook-key"' {config_yaml}""")
 
         new_as_token_facebook = get_as_token_from(config_yaml)
         new_hs_token_facebook = get_hs_token_from(config_yaml)
