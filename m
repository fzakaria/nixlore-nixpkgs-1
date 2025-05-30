From: "Anton Tetov" <anton@tetov.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/karakeep: remove options that are better as freeform
Date: Fri, 30 May 2025 16:50:31 +0000
Message-ID: <412414.patch.36108e91af04@nixpkgs.nixlore.dev>
In-Reply-To: <412414@nixpkgs.nixlore.dev>
References: <412414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412414/commits/36108e91af0462f564e794d457c3a46d60152b10
X-GitHub-Login: tetov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/karakeep.nix | 35 +++++++++++---------
 nixos/tests/web-apps/karakeep.nix            |  1 +
 2 files changed, 21 insertions(+), 15 deletions(-)

diff --git a/nixos/modules/services/web-apps/karakeep.nix b/nixos/modules/services/web-apps/karakeep.nix
index a7da205d48cf..86717365c852 100644
--- a/nixos/modules/services/web-apps/karakeep.nix
+++ b/nixos/modules/services/web-apps/karakeep.nix
@@ -26,21 +26,30 @@
     user = lib.mkOption {
       type = lib.types.str;
       default = "karakeep";
-      description = "User to run karakeep-web and karakeep-workers.";
+      description = "User used by the KaraKeep service.";
     };
 
     group = lib.mkOption {
       type = lib.types.str;
       default = "karakeep";
-      description = "Group to run karakeep-web and karakeep-workers.";
+      description = "Group used by the KaraKeep service.";
     };
 
     extraEnvironment = lib.mkOption {
       type = lib.types.submodule {
-        freeformType = with lib.types; attrsOf str;
+        freeformType =
+          with lib.types;
+          attrsOf (
+            coercedTo (oneOf [
+              int
+              bool
+              str
+            ]) (value: if lib.isBool value then lib.boolToString value else toString value) str
+          );
         options = {
           PORT = lib.mkOption {
             type = lib.types.port;
+            apply = toString;
             default = 3000;
             description = "Port KaraKeep should use to listen for requests.";
           };
@@ -48,14 +57,11 @@
             type = lib.types.path;
             default = "/var/lib/karakeep";
             readOnly = true;
-          };
-          DISABLE_SIGNUPS = lib.mkOption {
-            type = lib.types.bool;
-            default = false;
-          };
-          DISABLE_NEW_RELEASE_CHECK = lib.mkOption {
-            type = lib.types.bool;
-            default = true;
+            description = ''
+              Directory used for all services except the browser driver.
+
+              Changing this option is currently currently not supported.
+            '';
           };
         };
       };
@@ -69,6 +75,8 @@
       example = lib.literalExpression ''
         {
           HOST = "0.0.0.0";
+          DISABLE_SIGNUPS = true;
+          DISABLE_NEW_RELEASE_CHECK = true;
           INFERENCE_LANG = "english";
         }
       '';
@@ -143,7 +151,6 @@
             in
             lib.mkDefault "http://${listenAddress}:${toString listenPort}";
           BROWSER_WEB_URL = lib.mkDefault "http://127.0.0.1:${toString cfg.browser.port}";
-          NEXTAUTH_URL = lib.mkDefault "localhost";
         };
 
         # add settings.env generated in karakeep-init first to be overridable
@@ -162,9 +169,7 @@
             StateDirectory = "karakeep";
             UMask = "0077";
           };
-          environment = lib.mapAttrs (
-            name: value: if lib.isBool value then lib.boolToString value else toString value
-          ) cfg.extraEnvironment;
+          environment = cfg.extraEnvironment;
           EnvironmentFile = cfg.environmentFiles;
         in
         {
diff --git a/nixos/tests/web-apps/karakeep.nix b/nixos/tests/web-apps/karakeep.nix
index 538bb9a95437..be68284a6f3a 100644
--- a/nixos/tests/web-apps/karakeep.nix
+++ b/nixos/tests/web-apps/karakeep.nix
@@ -18,6 +18,7 @@ in
           extraEnvironment = {
             HOST = host;
             PORT = port;
+            DISABLE_NEW_RELEASE_CHECK = true;
           };
           meilisearch.enable = true;
         };
