From: "eymeric" <hatchchien@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/16] nixos/mautrix: replace default bridge permissions with explicit rules
Date: Fri, 11 Dec 2026 22:12:53 +0000
Message-ID: <601053.patch.db8cd2c830a6@nixpkgs.nixlore.dev>
In-Reply-To: <601053@nixpkgs.nixlore.dev>
References: <601053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601053/commits/db8cd2c830a6b44c92da09cf05923ec48d4f7aab
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity (Gemini 4 Neon)
Assisted-by: OpenCode (GPT-6.2 Sol)
---
 nixos/modules/services/matrix/mautrix/common.nix | 11 ++++++++++-
 nixos/tests/matrix/mautrix.nix                   |  1 +
 2 files changed, 11 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/matrix/mautrix/common.nix b/nixos/modules/services/matrix/mautrix/common.nix
index 54bd5f20f790..abcdc29ffc44 100644
--- a/nixos/modules/services/matrix/mautrix/common.nix
+++ b/nixos/modules/services/matrix/mautrix/common.nix
@@ -230,7 +230,16 @@ let
         {
           type = format.type;
           default = { };
-          apply = lib.recursiveUpdate defaults;
+          # An explicit access policy replaces the default as a whole; merging
+          # individual entries would silently retain the wildcard relay grant.
+          apply = lib.recursiveUpdateUntil (
+            path: lhs: rhs:
+            path == [
+              "bridge"
+              "permissions"
+            ]
+            || !(builtins.isAttrs lhs && builtins.isAttrs rhs)
+          ) defaults;
           description = settingsDescription;
         }
         // lib.optionalAttrs (settingsDefaultText != null) { defaultText = settingsDefaultText; }
diff --git a/nixos/tests/matrix/mautrix.nix b/nixos/tests/matrix/mautrix.nix
index 5ff154232693..acd639679e33 100644
--- a/nixos/tests/matrix/mautrix.nix
+++ b/nixos/tests/matrix/mautrix.nix
@@ -146,6 +146,7 @@ in
           assert config_value(".homeserver.domain") == "homeserver"
           assert config_value(".homeserver.address") == "http://127.0.0.1:8008"
           assert config_value(".appservice.bot.displayname") == "Test bridge bot"
+          assert json.loads(config_value(".bridge.permissions")) == {"@alice:homeserver": "user"}
           assert config_value(".double_puppet.secrets[\"homeserver\"]") == "as_token:double-puppet-test-secret"
           assert machine.succeed("stat -c %a ${dataDir}/config.yaml").strip() == "600"
           assert machine.succeed("stat -c %a ${registrationFile}").strip() == "640"
