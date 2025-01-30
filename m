From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] haskell: get rid of versionParts in matchGhcRules
Date: Thu, 30 Jan 2025 17:06:16 +0000
Message-ID: <378063.patch.f6ed09e5fb8f@nixpkgs.nixlore.dev>
In-Reply-To: <378063@nixpkgs.nixlore.dev>
References: <378063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378063/commits/f6ed09e5fb8f07671b65f8c81b8c31fff4c99438
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

versionParts isn't really used for all that much. Because it can't
be (easily) be passed through to other parts of the code (since
attribute names must be strings), it's a bit confusing why we are using
a list of version parts here, but nowhere else. Just using string
versions everywhere makes the code clearer and more uniform.
---
 pkgs/top-level/haskell-packages.nix | 26 +++++++++++++++-----------
 1 file changed, 15 insertions(+), 11 deletions(-)

diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index 70a74e86c374..e3ff976a3eaf 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -81,6 +81,10 @@ let
       ) (lib.length parts)
     );
 
+  # Convert a GHC version to the attribute under haskell.compiler/packages to use
+  # e.g. ghcVersionToAttr "9.8.4" == "ghc984"
+  ghcVersionToAttr = v: "ghc${lib.replaceStrings [ "." ] [ "" ] v}";
+
   # Takes a fix point as its input (pkgs.haskell.packages or pkgs.haskell.compiler)
   # and returns an attribute set of aliases that should be merged into them, e.g.
   # { ghc810 = …; ghc90 = …; … }. Which version to use is determined by ghcRules:
@@ -90,15 +94,14 @@ let
     set:
     let
       isReleaseSeries = v: lib.match "[0-9]+\\.[0-9]+" v != null;
-      versionToAttr = v: "ghc${lib.replaceStrings [ "." ] [ "" ] v}";
     in
     lib.mapAttrs'
       (
         series:
         { defaultVersion, ... }:
         {
-          name = versionToAttr series;
-          value = set.${versionToAttr defaultVersion};
+          name = ghcVersionToAttr series;
+          value = set.${ghcVersionToAttr defaultVersion};
         }
       )
       (
@@ -117,10 +120,7 @@ let
   # if the rule's attribute name is a prefix of the given GHC version.
   # Longer matching prefixes takes precedence.
   matchGhcRules =
-    versionParts:
-    let
-      version = lib.concatStringsSep "." versionParts;
-    in
+    version:
     lib.pipe ghcRules # see below
       [
         (lib.filterAttrs (
@@ -171,9 +171,9 @@ let
 
   # Find all GHC Nix expressions in the tree and automatically callGhc them.
   # Think ghcs by version like pkgs by name, though there is e.g. no sharding.
-  parseGhcFilename = builtins.match "([0-9]+)\\.([0-9]+)\\.([0-9]+)\\.nix";
   ghcsByVersion =
     let
+      parseGhcFilename = builtins.match "([0-9]+\\.[0-9]+\\.[0-9]+)\\.nix";
       exprDir = ../development/compilers/ghc;
     in
     lib.pipe exprDir [
@@ -181,9 +181,13 @@ let
       (builtins.mapAttrs (f: _: parseGhcFilename f))
       (lib.filterAttrs (_: parsed: parsed != null))
       (lib.mapAttrs' (
-        filename: versionParts: {
-          name = "ghc${lib.concatStrings versionParts}";
-          value = callGhc (exprDir + "/${filename}") (matchGhcRules versionParts);
+        filename: version':
+        let
+          version = builtins.head version';
+        in
+        {
+          name = ghcVersionToAttr version;
+          value = callGhc (exprDir + "/${filename}") (matchGhcRules version);
         }
       ))
     ];
