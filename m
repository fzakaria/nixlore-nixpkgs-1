From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] build-support/buildNpmPackage: Hoist npmHooks into higher scope
Date: Thu, 28 Dec 2023 13:47:44 +0000
Message-ID: <277329.patch.aed9ac2d8fb4@nixpkgs.nixlore.dev>
In-Reply-To: <277329@nixpkgs.nixlore.dev>
References: <277329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277329/commits/aed9ac2d8fb47f314ed9454243097e5e0a0bf5bf
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../node/build-npm-package/default.nix         | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/pkgs/build-support/node/build-npm-package/default.nix b/pkgs/build-support/node/build-npm-package/default.nix
index 42c6a9c065b2..516d698dfed4 100644
--- a/pkgs/build-support/node/build-npm-package/default.nix
+++ b/pkgs/build-support/node/build-npm-package/default.nix
@@ -6,6 +6,14 @@
 , darwin
 } @ topLevelArgs:
 
+let
+  # .override {} negates splicing, so we need to use buildPackages explicitly
+  npmHooks' = buildPackages.npmHooks.override {
+    inherit nodejs;
+  };
+
+in
+
 { name ? "${args.pname}-${args.version}"
 , src ? null
 , srcs ? null
@@ -53,13 +61,15 @@
 } @ args:
 
 let
-  # .override {} negates splicing, so we need to use buildPackages explicitly
-  npmHooks = buildPackages.npmHooks.override {
-    inherit nodejs;
-  };
+  # Use precomputed npmHooks if nodejs is not overriden
+  npmHooks =
+    if nodejs != topLevelArgs.nodejs then buildPackages.npmHooks.override { inherit nodejs; }
+    else npmHooks';
 
   inherit (npmHooks) npmConfigHook npmBuildHook npmInstallHook;
+
 in
+
 stdenv.mkDerivation (args // {
   inherit npmDeps npmBuildScript;
 
