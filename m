From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/22] stash: migrate secrets to the fileSecrets contract
Date: Fri, 03 Apr 2026 16:53:43 +0000
Message-ID: <506343.patch.e798b0650675@nixpkgs.nixlore.dev>
In-Reply-To: <506343@nixpkgs.nixlore.dev>
References: <506343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506343/commits/e798b06506754f786804dd54f13d9090827d9cd1
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Introduce `secretOptionType` (a `oneOf [ path contractSecretsType ]`) for the
three secret options and update the startup script to use
`lib.contract.isInstance` to branch between a plain path and a contract result.

Rename `jwtSecretKeyFile`/`sessionStoreKeyFile` to `jwtSecretKey`/`sessionStoreKey`,
keeping the old names working via `mkRenamedOptionModule` so existing
configurations continue to evaluate with a deprecation warning.

Register `passwordFile`, `jwtSecretKey`, and `sessionStoreKey` with the
fileSecrets contract system via `contracts.fileSecrets.want.stash` so providers
can fulfill them, and default `jwtSecretKey`/`sessionStoreKey` to the contract
result so users relying on a fileSecrets provider need not set them explicitly.

Assisted-by: Claude:claude-opus-4-8
---
 nixos/modules/services/web-apps/stash.nix |  66 ++++++++++++--
 nixos/tests/stash.nix                     | 101 ++++++++++++----------
 2 files changed, 111 insertions(+), 56 deletions(-)

diff --git a/nixos/modules/services/web-apps/stash.nix b/nixos/modules/services/web-apps/stash.nix
index e4e1c65d0932..ce4f1add6af5 100644
--- a/nixos/modules/services/web-apps/stash.nix
+++ b/nixos/modules/services/web-apps/stash.nix
@@ -6,6 +6,7 @@
 }:
 let
   inherit (lib)
+    contracts
     getExe
     literalExpression
     mkEnableOption
@@ -16,6 +17,8 @@ let
     toUpper
     types
     ;
+  inherit (contracts) fileSecrets;
+  inherit (config.contracts.fileSecrets.results.stash) jwtSecretKey sessionStoreKey;
 
   cfg = config.services.stash;
 
@@ -366,8 +369,35 @@ let
             done
           '';
     };
+
+  secretOptionType =
+    let
+      contractSecretsType = fileSecrets.mkContract {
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
@@ -418,7 +448,7 @@ in
       };
 
       passwordFile = mkOption {
-        type = types.nullOr types.path;
+        type = types.nullOr secretOptionType;
         default = null;
         example = "/path/to/password/file";
         description = ''
@@ -431,13 +461,21 @@ in
         '';
       };
 
-      jwtSecretKeyFile = mkOption {
-        type = types.path;
+      jwtSecretKey = mkOption {
+        type = secretOptionType;
         description = "Path to file containing a secret used to sign JWT tokens.";
+        default.result = jwtSecretKey;
+        defaultText = ''
+          { result = config.contracts.fileSecrets.results.stash.jwtSecretKey; }
+        '';
       };
-      sessionStoreKeyFile = mkOption {
-        type = types.path;
+      sessionStoreKey = mkOption {
+        type = secretOptionType;
         description = "Path to file containing a secret for session store.";
+        default.result = sessionStoreKey;
+        defaultText = ''
+          { result = config.contracts.fileSecrets.results.stash.sessionStoreKey; }
+        '';
       };
 
       mutableSettings = mkOption {
@@ -473,6 +511,12 @@ in
       }
     ];
 
+    contracts.fileSecrets.want.stash = {
+      passwordFile = if isInstance cfg.passwordFile then cfg.passwordFile else { };
+      jwtSecretKey = if isInstance cfg.jwtSecretKey then cfg.jwtSecretKey else { };
+      sessionStoreKey = if isInstance cfg.sessionStoreKey then cfg.sessionStoreKey else { };
+    };
+
     services.stash.settings = {
       username = mkIf (cfg.username != null) cfg.username;
       plugins_path = mkIf (!cfg.mutablePlugins) cfg.plugins;
@@ -514,9 +558,15 @@ in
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
index 838a5e8a43c6..364ae5803c2f 100644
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
+          passwordFile.result = config.contracts.fileSecrets.results.stash.passwordFile;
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
