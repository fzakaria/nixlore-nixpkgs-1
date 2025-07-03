From: "Igal Tabachnik" <hmemcpy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] amp-cli: fix entry point
Date: Thu, 03 Jul 2025 12:32:15 +0000
Message-ID: <422075.patch.9ffe8f9cbf55@nixpkgs.nixlore.dev>
In-Reply-To: <422075@nixpkgs.nixlore.dev>
References: <422075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422075/commits/9ffe8f9cbf558c890357d819c4d735abaed76c14
X-GitHub-Login: hmemcpy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/am/amp-cli/package-lock.json | 10 +++++-----
 pkgs/by-name/am/amp-cli/package.nix       |  8 ++++----
 2 files changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/am/amp-cli/package-lock.json b/pkgs/by-name/am/amp-cli/package-lock.json
index 172af7d3f9a7..07742856aec4 100644
--- a/pkgs/by-name/am/amp-cli/package-lock.json
+++ b/pkgs/by-name/am/amp-cli/package-lock.json
@@ -5,7 +5,7 @@
   "packages": {
     "": {
       "dependencies": {
-        "@sourcegraph/amp": "^0.0.1750924878-gfee7d7"
+        "@sourcegraph/amp": "^0.0.1751544357-g213afc"
       }
     },
     "node_modules/@colors/colors": {
@@ -29,9 +29,9 @@
       }
     },
     "node_modules/@sourcegraph/amp": {
-      "version": "0.0.1750924878-gfee7d7",
-      "resolved": "https://registry.npmjs.org/@sourcegraph/amp/-/amp-0.0.1750924878-gfee7d7.tgz",
-      "integrity": "sha512-3TZRSPaQY1eSIyAy4m/wSmW8CUq33r1oZfxguq2IWBLYdud90vPoLgOf6Hl9ZX3bkiLVRiU34oXXMmhb2Z5nzA==",
+      "version": "0.0.1751544357-g213afc",
+      "resolved": "https://registry.npmjs.org/@sourcegraph/amp/-/amp-0.0.1751544357-g213afc.tgz",
+      "integrity": "sha512-EBoakK3uItuzrhRlE1qHPuZB5N3ifHawEjpegVcZY3LUmi3oZxAtgSgjQujWqGJlZSLup9Vja0hubJzdZqA23w==",
       "dependencies": {
         "@vscode/ripgrep": "1.15.11",
         "commander": "^11.1.0",
@@ -43,7 +43,7 @@
         "xdg-basedir": "^5.1.0"
       },
       "bin": {
-        "amp": "dist/amp.js"
+        "amp": "dist/main.js"
       },
       "engines": {
         "node": ">=18"
diff --git a/pkgs/by-name/am/amp-cli/package.nix b/pkgs/by-name/am/amp-cli/package.nix
index b996cab50b1e..2d815baef40d 100644
--- a/pkgs/by-name/am/amp-cli/package.nix
+++ b/pkgs/by-name/am/amp-cli/package.nix
@@ -9,11 +9,11 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "amp-cli";
-  version = "0.0.1750924878-gfee7d7";
+  version = "0.0.1751544357-g213afc";
 
   src = fetchzip {
     url = "https://registry.npmjs.org/@sourcegraph/amp/-/amp-${finalAttrs.version}.tgz";
-    hash = "sha256-scp4Nw6fwn8uB5oLPg6eWkT7+YGFV/B5VlQbbFimsLg=";
+    hash = "sha256-7Nn0Y3ksI69G6PA6KUFLVMA49+NK6Y9rCj2N2oLvFz8=";
   };
 
   postPatch = ''
@@ -40,12 +40,12 @@ buildNpmPackage (finalAttrs: {
     # Create a wrapper script that will be installed by npm
     cat > bin/amp-wrapper.js << EOF
     #!/usr/bin/env node
-    require('@sourcegraph/amp/dist/amp.js')
+    import('@sourcegraph/amp/dist/main.js')
     EOF
     chmod +x bin/amp-wrapper.js
   '';
 
-  npmDepsHash = "sha256-INH8Pulds05pZm6DeaFYfZR+1derav2ZjQC6aPx+8qA=";
+  npmDepsHash = "sha256-EsaAXo54CuQnPVJJsjuph1htciWdxXvGAK2R4a0nOow=";
 
   propagatedBuildInputs = [
     ripgrep
