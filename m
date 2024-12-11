From: "detroyejr" <detroyejr@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pandoc: add version 3.5
Date: Wed, 11 Dec 2024 00:37:22 +0000
Message-ID: <364072.patch.870faccd6ce0@nixpkgs.nixlore.dev>
In-Reply-To: <364072@nixpkgs.nixlore.dev>
References: <364072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364072/commits/870faccd6ce052b8b7a6e046320076de85aed2ed
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5c913007c6234133035e64048cbdf42764b5f723)
---
 pkgs/by-name/pa/pandoc/package.nix | 23 ++++++++++++++++-------
 pkgs/top-level/all-packages.nix    |  2 ++
 2 files changed, 18 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/pa/pandoc/package.nix b/pkgs/by-name/pa/pandoc/package.nix
index 9d0c511f6479..341edadd2617 100644
--- a/pkgs/by-name/pa/pandoc/package.nix
+++ b/pkgs/by-name/pa/pandoc/package.nix
@@ -1,13 +1,22 @@
-{ stdenv, lib, haskellPackages, haskell, removeReferencesTo, installShellFiles }:
+{
+  stdenv,
+  lib,
+  haskellPackages,
+  haskell,
+  removeReferencesTo,
+  installShellFiles,
+  selectPandocCLI ? (p: p.pandoc-cli), # The version of pandoc-cli choosen from haskellPackages.
+}:
 
 let
   # Since pandoc 3.0 the pandoc binary resides in the pandoc-cli package.
-  static = haskell.lib.compose.justStaticExecutables haskellPackages.pandoc-cli;
+  static = haskell.lib.compose.justStaticExecutables pandoc-cli;
+  pandoc-cli = selectPandocCLI haskellPackages;
 
 in
   (haskell.lib.compose.overrideCabal (drv: {
     configureFlags = drv.configureFlags or [] ++ ["-fembed_data_files"];
-    buildDepends = drv.buildDepends or [] ++ [haskellPackages.file-embed];
+    buildDepends = drv.buildDepends or [] ++ [pandoc-cli.scope.file-embed];
     buildTools = (drv.buildTools or []) ++ [
       removeReferencesTo
       installShellFiles
@@ -22,13 +31,13 @@ in
     # For details see: https://github.com/NixOS/nixpkgs/issues/34376
     postInstall = drv.postInstall or "" + ''
       remove-references-to \
-        -t ${haskellPackages.pandoc-types} \
+        -t ${pandoc-cli.scope.pandoc-types} \
         $out/bin/pandoc
       remove-references-to \
-        -t ${haskellPackages.warp} \
+        -t ${pandoc-cli.scope.warp} \
         $out/bin/pandoc
       remove-references-to \
-        -t ${haskellPackages.pandoc} \
+        -t ${pandoc-cli.scope.pandoc} \
         $out/bin/pandoc
     '' + lib.optionalString (stdenv.buildPlatform == stdenv.hostPlatform) ''
       mkdir -p $out/share/bash-completion/completions
@@ -44,5 +53,5 @@ in
     # lead to a transitive runtime dependency on the whole GHC distribution.
     # This should ideally be fixed in haskellPackages (or even Cabal),
     # but a minimal pandoc is important enough to patch it manually.
-    disallowedReferences = [ haskellPackages.pandoc-types haskellPackages.warp haskellPackages.pandoc ];
+    disallowedReferences = [ pandoc-cli.scope.pandoc-types pandoc-cli.scope.warp pandoc-cli.scope.pandoc ];
   })
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d7c8e8cc58fa..0cbc022ef47e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4835,6 +4835,8 @@ with pkgs;
 
   pakcs = callPackage ../development/compilers/pakcs { };
 
+  pandoc_3_5 = callPackage ../by-name/pa/pandoc/package.nix { selectPandocCLI = (p: p.pandoc-cli_3_5); };
+
   paperwork = callPackage ../applications/office/paperwork/paperwork-gtk.nix { };
 
   parallel = callPackage ../tools/misc/parallel { };
