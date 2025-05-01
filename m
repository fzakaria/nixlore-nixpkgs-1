From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] buildNpmPackage: add packageJSON attribute to make npmDeps rebuild
Date: Thu, 01 May 2025 21:07:11 +0000
Message-ID: <403450.patch.545b274d6611@nixpkgs.nixlore.dev>
In-Reply-To: <403450@nixpkgs.nixlore.dev>
References: <403450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403450/commits/545b274d66111bf16c70b53fc3e13740a9a0f8fa
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/node/build-npm-package/default.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/node/build-npm-package/default.nix b/pkgs/build-support/node/build-npm-package/default.nix
index 69181aee399c..7d62e6045ebc 100644
--- a/pkgs/build-support/node/build-npm-package/default.nix
+++ b/pkgs/build-support/node/build-npm-package/default.nix
@@ -23,6 +23,7 @@ lib.extendMkDerivation {
       patchFlags ? [ ],
       nativeBuildInputs ? [ ],
       buildInputs ? [ ],
+      packageJSON ? null,
       # The output hash of the dependencies for this project.
       # Can be calculated in advance with prefetch-npm-deps.
       npmDepsHash ? "",
@@ -64,7 +65,13 @@ lib.extendMkDerivation {
           postPatch
           patchFlags
           ;
-        name = "${name}-npm-deps";
+        name =
+          let
+            suffix =
+              lib.optionalString (finalAttrs.packageJSON != null)
+                "-${(lib.removeSuffix "-package.json" (lib.removePrefix "${builtins.storeDir}/" finalAttrs.packageJSON))}";
+          in
+          "${name}-npm-deps${suffix}";
         hash = npmDepsHash;
       },
       # Custom npmConfigHook
@@ -83,7 +90,7 @@ lib.extendMkDerivation {
       };
     in
     {
-      inherit npmDeps npmBuildScript;
+      inherit npmDeps npmBuildScript packageJSON;
 
       nativeBuildInputs =
         nativeBuildInputs
