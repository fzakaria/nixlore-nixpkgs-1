From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodePackages.rollup: drop
Date: Mon, 28 Apr 2025 16:00:42 +0000
Message-ID: <402567.patch.705846658fcc@nixpkgs.nixlore.dev>
In-Reply-To: <402567@nixpkgs.nixlore.dev>
References: <402567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402567/commits/705846658fcc28fd02cc8d35b2ea48731a2cf2d4
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It fails to execute with

    Error: Cannot find module '@rollup/rollup-linux-x64-gnu'
---
 pkgs/development/node-packages/aliases.nix    |  1 +
 .../node-packages/node-packages.json          |  1 -
 .../node-packages/node-packages.nix           | 21 -------------------
 3 files changed, 1 insertion(+), 22 deletions(-)

diff --git a/pkgs/development/node-packages/aliases.nix b/pkgs/development/node-packages/aliases.nix
index 6b2588d4b3da..857a3228cdae 100644
--- a/pkgs/development/node-packages/aliases.nix
+++ b/pkgs/development/node-packages/aliases.nix
@@ -187,6 +187,7 @@ mapAliases {
   remod-cli = pkgs.remod; # added 2024-12-04
   "reveal.js" = throw "reveal.js was removed because it provides no executable"; # added 2025-03-23
   reveal-md = pkgs.reveal-md; # added 2023-07-31
+  rollup = throw "rollup has been removed because it was broken"; # added 2025-04-28
   inherit (pkgs) rtlcss; # added 2023-08-29
   s3http = throw "s3http was removed because it was abandoned upstream"; # added 2023-08-18
   inherit (pkgs) serverless; # Added 2023-11-29
diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
index 33d1e81694b5..546c9aa642d3 100644
--- a/pkgs/development/node-packages/node-packages.json
+++ b/pkgs/development/node-packages/node-packages.json
@@ -138,7 +138,6 @@
 , "purs-tidy"
 , "purty"
 , "rimraf"
-, "rollup"
 , "sass"
 , "semver"
 , "serve"
diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix
index d2cc1ac4c48d..2b95827a05d9 100644
--- a/pkgs/development/node-packages/node-packages.nix
+++ b/pkgs/development/node-packages/node-packages.nix
@@ -62086,27 +62086,6 @@ in
     bypassCache = true;
     reconstructLock = true;
   };
-  rollup = nodeEnv.buildNodePackage {
-    name = "rollup";
-    packageName = "rollup";
-    version = "4.35.0";
-    src = fetchurl {
-      url = "https://registry.npmjs.org/rollup/-/rollup-4.35.0.tgz";
-      sha512 = "kg6oI4g+vc41vePJyO6dHt/yl0Rz3Thv0kJeVQ3D1kS3E5XSuKbPc29G4IpT/Kv1KQwgHVcN+HtyS+HYLNSvQg==";
-    };
-    dependencies = [
-      sources."@types/estree-1.0.6"
-    ];
-    buildInputs = globalBuildInputs;
-    meta = {
-      description = "Next-generation ES module bundler";
-      homepage = "https://rollupjs.org/";
-      license = "MIT";
-    };
-    production = true;
-    bypassCache = true;
-    reconstructLock = true;
-  };
   sass = nodeEnv.buildNodePackage {
     name = "sass";
     packageName = "sass";
