From: "TheRealGramdalf" <gramdalftech@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dashy-ui: Pin nodejs to a supported version
Date: Tue, 07 Jan 2025 21:27:51 +0000
Message-ID: <371920.patch.a586f499ab36@nixpkgs.nixlore.dev>
In-Reply-To: <371920@nixpkgs.nixlore.dev>
References: <371920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371920/commits/a586f499ab36413182a1ead3e31a54b948df733a
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/dashy-ui/package.nix | 23 ++++++++++++++++++++---
 1 file changed, 20 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/da/dashy-ui/package.nix b/pkgs/by-name/da/dashy-ui/package.nix
index d7245ad19b33..d5fcbff2a4f2 100644
--- a/pkgs/by-name/da/dashy-ui/package.nix
+++ b/pkgs/by-name/da/dashy-ui/package.nix
@@ -5,7 +5,11 @@
   fetchYarnDeps,
   yarnConfigHook,
   yarnBuildHook,
-  nodejs,
+  yarn,
+  fixup-yarn-lock,
+  prefetch-yarn-deps,
+  nodejs_20,
+  nodejs-slim_20,
   yq-go,
   settings ? { },
 }:
@@ -41,9 +45,22 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   nativeBuildInputs = [
-    yarnConfigHook
+    # This is required to fully pin the NodeJS version, since yarn*Hooks pull in the latest LTS in nixpkgs
+    # The yarn override is the only one technically required (fixup-yarn-lock and prefetch-yarn-deps' node version doesn't affect the end result),
+    # but they've been overridden for the sake of consistency/in case future updates to dashy/node would cause issues with differing major versions
+    (yarnConfigHook.override {
+      fixup-yarn-lock = fixup-yarn-lock.override {
+        nodejs-slim = nodejs-slim_20;
+      };
+      prefetch-yarn-deps = prefetch-yarn-deps.override {
+        nodejs-slim = nodejs-slim_20;
+      };
+      yarn = yarn.override {
+        nodejs = nodejs_20;
+      };
+    })
     yarnBuildHook
-    nodejs
+    nodejs_20
     # For yaml parsing
     yq-go
   ];
