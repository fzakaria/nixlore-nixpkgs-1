From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/19] stash: migrate secrets to the fileSecrets contract
Date: Fri, 03 Apr 2026 16:53:43 +0000
Message-ID: <506343.patch.404c9bbff6c5@nixpkgs.nixlore.dev>
In-Reply-To: <506343@nixpkgs.nixlore.dev>
References: <506343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506343/commits/404c9bbff6c55d13a2ecdc23d880aefd5525ef6d
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add `secretOptionType`, a `oneOf [ path contractSecretsType ]`, for the three secret options. The contract type comes from `fileSecrets.mkContract [ "stash" name ]`, thus the default of each `result` comes from `config.contracts.fileSecrets.results.stash.<name>`. The startup script uses `lib.contract.isInstance` to select between a plain path and a contract result.

Rename `jwtSecretKeyFile`/`sessionStoreKeyFile` to `jwtSecretKey`/`sessionStoreKey`. `mkRenamedOptionModule` keeps the old names, with a deprecation warning.

Send `passwordFile`, `jwtSecretKey` and `sessionStoreKey` to `contracts.fileSecrets.want.stash` when they are contract instances, so that a provider can fulfill them. `jwtSecretKey` and `sessionStoreKey` default to `{ }`, thus a user with a fileSecrets provider does not have to set them.

Assisted-by: Claude:claude-opus-4-8
Assisted-by: Claude:claude-fable-5-2
---
 nixos/modules/services/web-apps/stash.nix |  57 ++++++++++--
 nixos/tests/stash.nix                     | 101 ++++++++++++----------
 2 files changed, 102 insertions(+), 56 deletions(-)

diff --git a/nixos/modules/services/web-apps/stash.nix b/nixos/modules/services/web-apps/stash.nix
index e4e1c65d0932..f66e009d4b92 100644
--- a/nixos/modules/services/web-apps/stash.nix
+++ b/nixos/modules/services/web-apps/stash.nix
@@ -16,6 +16,7 @@ let
     toUpper
     types
     ;
+  inherit (lib.contract.forModule config) fileSecrets;
 
   cfg = config.services.stash;
 
@@ -366,8 +367,36 @@ let
             done
           '';
     };
+
+  secretOptionType =
+    name:
+    let
+      contractSecretsType = fileSecrets.mkContract [ "stash" name ] {
+        request = {
+          owner.default = cfg.user;
+          group.default = cfg.group;
+        };
+      };
+    in
+    types.oneOf [
+      types.path
+      contractSecretsType
+    ];
+
+  inherit (lib.contract) isInstance;
 in
 {
+  imports = [
+    (lib.mkRenamedOptionModule
+      [ "services" "stash" "jwtSecretKeyFile" ]
+      [ "services" "stash" "jwtSecretKey" ]
+    )
+    (lib.mkRenamedOptionModule
+      [ "services" "stash" "sessionStoreKeyFile" ]
+      [ "services" "stash" "sessionStoreKey" ]
+    )
+  ];
+
   meta = {
     buildDocsInSandbox = false;
     maintainers = with lib.maintainers; [ DrakeTDL ];
@@ -418,7 +447,7 @@ in
       };
 
       passwordFile = mkOption {
-        type = types.nullOr types.path;
+        type = types.nullOr (secretOptionType "passwordFile");
         default = null;
         example = "/path/to/password/file";
         description = ''
@@ -431,13 +460,15 @@ in
         '';
       };
 
-      jwtSecretKeyFile = mkOption {
-        type = types.path;
+      jwtSecretKey = mkOption {
+        type = secretOptionType "jwtSecretKey";
         description = "Path to file containing a secret used to sign JWT tokens.";
+        default = { };
       };
-      sessionStoreKeyFile = mkOption {
-        type = types.path;
+      sessionStoreKey = mkOption {
+        type = secretOptionType "sessionStoreKey";
         description = "Path to file containing a secret for session store.";
+        default = { };
       };
 
       mutableSettings = mkOption {
@@ -473,6 +504,10 @@ in
       }
     ];
 
+    contracts.fileSecrets.want.stash = lib.mapAttrs (_: v: mkIf (isInstance v) v) {
+      inherit (cfg) passwordFile jwtSecretKey sessionStoreKey;
+    };
+
     services.stash.settings = {
       username = mkIf (cfg.username != null) cfg.username;
       plugins_path = mkIf (!cfg.mutablePlugins) cfg.plugins;
@@ -514,9 +549,15 @@ in
               install -d ${cfg.settings.generated}
               if [[ -z "${toString cfg.mutableSettings}" || ! -f ${cfg.dataDir}/config.yml ]]; then
                 env \
-                  password=$(< ${cfg.passwordFile}) \
-                  jwtSecretKeyFile=$(< ${cfg.jwtSecretKeyFile}) \
-                  sessionStoreKeyFile=$(< ${cfg.sessionStoreKeyFile}) \
+                  password=$(< ${
+                    if isInstance cfg.passwordFile then cfg.passwordFile.result.path else cfg.passwordFile
+                  }) \
+                  jwtSecretKeyFile=$(< ${
+                    if isInstance cfg.jwtSecretKey then cfg.jwtSecretKey.result.path else cfg.jwtSecretKey
+                  }) \
+                  sessionStoreKeyFile=$(< ${
+                    if isInstance cfg.sessionStoreKey then cfg.sessionStoreKey.result.path else cfg.sessionStoreKey
+                  }) \
                   ${lib.getExe pkgs.yq-go} '
                     .jwt_secret_key = strenv(jwtSecretKeyFile) |
                     .session_store_key = strenv(sessionStoreKeyFile) |
diff --git a/nixos/tests/stash.nix b/nixos/tests/stash.nix
index 838a5e8a43c6..da0f19ed3806 100644
--- a/nixos/tests/stash.nix
+++ b/nixos/tests/stash.nix
@@ -9,61 +9,66 @@ import ./make-test-python.nix (
     name = "stash";
     meta.maintainers = pkgs.stash.meta.maintainers;
 
-    nodes.machine = {
-      services.stash = {
-        inherit dataDir;
-        enable = true;
+    nodes.machine =
+      { config, ... }:
+      {
+        services.stash = {
+          inherit dataDir;
+          enable = true;
 
-        username = "test";
-        passwordFile = pkgs.writeText "stash-password" "MyPassword";
+          username = "test";
 
-        jwtSecretKeyFile = pkgs.writeText "jwt_secret_key" "aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa";
-        sessionStoreKeyFile = pkgs.writeText "session_store_key" "bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb";
+          plugins =
+            let
+              src = pkgs.fetchFromGitHub {
+                owner = "stashapp";
+                repo = "CommunityScripts";
+                rev = "9b6fac4934c2fac2ef0859ea68ebee5111fc5be5";
+                hash = "sha256-PO3J15vaA7SD4r/LyHlXjnpaeYAN9Q++O94bIWdz7OA=";
+              };
+            in
+            [
+              (pkgs.runCommand "stashNotes" { inherit src; } ''
+                mkdir -p $out/plugins
+                cp -r $src/plugins/stashNotes $out/plugins/stashNotes
+              '')
+              (pkgs.runCommand "Theme-Plex" { inherit src; } ''
+                mkdir -p $out/plugins
+                cp -r $src/themes/Theme-Plex $out/plugins/Theme-Plex
+              '')
+            ];
 
-        plugins =
-          let
-            src = pkgs.fetchFromGitHub {
-              owner = "stashapp";
-              repo = "CommunityScripts";
-              rev = "9b6fac4934c2fac2ef0859ea68ebee5111fc5be5";
-              hash = "sha256-PO3J15vaA7SD4r/LyHlXjnpaeYAN9Q++O94bIWdz7OA=";
-            };
-          in
-          [
-            (pkgs.runCommand "stashNotes" { inherit src; } ''
-              mkdir -p $out/plugins
-              cp -r $src/plugins/stashNotes $out/plugins/stashNotes
-            '')
-            (pkgs.runCommand "Theme-Plex" { inherit src; } ''
-              mkdir -p $out/plugins
-              cp -r $src/themes/Theme-Plex $out/plugins/Theme-Plex
-            '')
-          ];
+          mutableScrapers = true;
+          scrapers =
+            let
+              src = pkgs.fetchFromGitHub {
+                owner = "stashapp";
+                repo = "CommunityScrapers";
+                rev = "2ece82d17ddb0952c16842b0775274bcda598d81";
+                hash = "sha256-AEmnvM8Nikhue9LNF9dkbleYgabCvjKHtzFpMse4otM=";
+              };
+            in
+            [
+              (pkgs.runCommand "FTV" { inherit src; } ''
+                mkdir -p $out/scrapers/FTV
+                cp -r $src/scrapers/FTV.yml $out/scrapers/FTV
+              '')
+            ];
 
-        mutableScrapers = true;
-        scrapers =
-          let
-            src = pkgs.fetchFromGitHub {
-              owner = "stashapp";
-              repo = "CommunityScrapers";
-              rev = "2ece82d17ddb0952c16842b0775274bcda598d81";
-              hash = "sha256-AEmnvM8Nikhue9LNF9dkbleYgabCvjKHtzFpMse4otM=";
-            };
-          in
-          [
-            (pkgs.runCommand "FTV" { inherit src; } ''
-              mkdir -p $out/scrapers/FTV
-              cp -r $src/scrapers/FTV.yml $out/scrapers/FTV
-            '')
-          ];
+          settings = {
+            inherit host port;
 
-        settings = {
-          inherit host port;
-
-          stash = [ { path = "/srv"; } ];
+            stash = [ { path = "/srv"; } ];
+          };
+          passwordFile = { };
+        };
+        contracts.fileSecrets.defaultProvider = config.contracts.fileSecrets.providers.hardcoded-secret;
+        testing.hardcoded-secret.fileSecrets.stash = {
+          passwordFile.content = "MyPassword";
+          jwtSecretKey.content = "aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa";
+          sessionStoreKey.content = "bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb";
         };
       };
-    };
 
     testScript = ''
       machine.wait_for_unit("stash.service")
