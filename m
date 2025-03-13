From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yo: mark broken
Date: Thu, 13 Mar 2025 04:04:46 +0000
Message-ID: <389426.patch.662b51f1077a@nixpkgs.nixlore.dev>
In-Reply-To: <389426@nixpkgs.nixlore.dev>
References: <389426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389426/commits/662b51f1077a6614ce2b28154e572e27f9919c5d
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running yo fails with

    Error [ERR_MODULE_NOT_FOUND]: Cannot find package 'slash' imported from /nix/store/4mxgc9v3bhdy40g0yi0ly24gzijn4pk8-yo-5.1.0/lib/node_modules/yo/node_modules/@yeoman/conflicter/dist/yo-resolve.js
        at Object.getPackageJSONURL (node:internal/modules/package_json_reader:268:9)
        at packageResolve (node:internal/modules/esm/resolve:768:81)
        at moduleResolve (node:internal/modules/esm/resolve:854:18)
        at defaultResolve (node:internal/modules/esm/resolve:984:11)
        at ModuleLoader.defaultResolve (node:internal/modules/esm/loader:685:12)
        at #cachedDefaultResolve (node:internal/modules/esm/loader:634:25)
        at ModuleLoader.resolve (node:internal/modules/esm/loader:617:38)
        at ModuleLoader.getModuleJobForImport (node:internal/modules/esm/loader:273:38)
        at ModuleJob._link (node:internal/modules/esm/module_job:135:49)
---
 pkgs/by-name/yo/yo/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/yo/yo/package.nix b/pkgs/by-name/yo/yo/package.nix
index f76ed3dc12bf..1d502b1ba803 100644
--- a/pkgs/by-name/yo/yo/package.nix
+++ b/pkgs/by-name/yo/yo/package.nix
@@ -20,6 +20,7 @@ buildNpmPackage rec {
   dontNpmBuild = true;
 
   meta = {
+    broken = true; # Cannot find package 'slash'
     description = "CLI tool for running Yeoman generators";
     homepage = "https://github.com/yeoman/yo";
     license = lib.licenses.bsd2;
