From: "Ivan Mincik" <ivan.mincik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] proj: add optional support to install proj-data resource files
Date: Wed, 10 Jan 2024 15:45:16 +0000
Message-ID: <280062.patch.6904ffe64345@nixpkgs.nixlore.dev>
In-Reply-To: <280062@nixpkgs.nixlore.dev>
References: <280062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280062/commits/6904ffe643458e0c7dfc68731a4caeeccd020b2f
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/proj/default.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/proj/default.nix b/pkgs/development/libraries/proj/default.nix
index fedb1b003d96..759b39a026b9 100644
--- a/pkgs/development/libraries/proj/default.nix
+++ b/pkgs/development/libraries/proj/default.nix
@@ -1,11 +1,14 @@
 { lib
 , stdenv
+, callPackage
 , fetchFromGitHub
-, fetchpatch
+
+# install grid resource files from proj-data package
+, withProjData ? false
+
 , cmake
 , pkg-config
 , buildPackages
-, callPackage
 , sqlite
 , libtiff
 , curl
@@ -13,6 +16,7 @@
 , nlohmann_json
 , python3
 , cacert
+, proj-data
 }:
 
 stdenv.mkDerivation (finalAttrs: rec {
@@ -58,6 +62,10 @@ stdenv.mkDerivation (finalAttrs: rec {
 
   doCheck = true;
 
+  postInstall = lib.optionalString withProjData ''
+    cp --recursive ${proj-data}/* $out/share/proj/
+  '';
+
   passthru.tests = {
     python = python3.pkgs.pyproj;
     proj = callPackage ./tests.nix { proj = finalAttrs.finalPackage; };
