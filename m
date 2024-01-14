From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.xml2: fix build with newer libxml2
Date: Sun, 14 Jan 2024 20:45:57 +0000
Message-ID: <281010.patch.72febd41954c@nixpkgs.nixlore.dev>
In-Reply-To: <281010@nixpkgs.nixlore.dev>
References: <281010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281010/commits/72febd41954cdaab7256f53cd27e05440db63bd5
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Newer release of package has that change, but updating would require
larger cran-packages update that is more than I want to bite off to fix
this build.

See also https://github.com/r-lib/xml2/issues/418
---
 pkgs/development/r-modules/default.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 0f766eac54ec..3f360787d257 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -3,7 +3,7 @@
 { R, pkgs, overrides }:
 
 let
-  inherit (pkgs) cacert fetchurl stdenv lib;
+  inherit (pkgs) cacert fetchpatch2 fetchurl stdenv lib;
 
   buildRPackage = pkgs.callPackage ./generic-builder.nix {
     inherit R;
@@ -955,6 +955,13 @@ let
     });
 
     xml2 = old.xml2.overrideAttrs (attrs: {
+      patches = [
+        (fetchpatch2 {
+          url = "https://github.com/r-lib/xml2/commit/e4a54aeb0fc1898933e99260499a5c9e8b9b626b.patch";
+          hash = "sha256-/NFZGnZlnArr/Bchr0XQhoKQBL14oRc8V+yNplM2chM=";
+          excludes = [ "NEWS.md" ];
+        })
+      ];
       preConfigure = ''
         export LIBXML_INCDIR=${pkgs.libxml2.dev}/include/libxml2
         patchShebangs configure
