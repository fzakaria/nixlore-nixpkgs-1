From: "azahi" <azat@bahawi.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] torrenttools: fix tests and refactor
Date: Mon, 06 Jan 2025 09:29:52 +0000
Message-ID: <371376.patch.9350a530c442@nixpkgs.nixlore.dev>
In-Reply-To: <371376@nixpkgs.nixlore.dev>
References: <371376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371376/commits/9350a530c442d78bd5a645b6eb93f4d4dbe5bcf9
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/torrenttools/default.nix | 29 +++++++++++++-----------
 1 file changed, 16 insertions(+), 13 deletions(-)

diff --git a/pkgs/tools/misc/torrenttools/default.nix b/pkgs/tools/misc/torrenttools/default.nix
index 27e7eae1bd45..51891ba9dbad 100644
--- a/pkgs/tools/misc/torrenttools/default.nix
+++ b/pkgs/tools/misc/torrenttools/default.nix
@@ -1,22 +1,23 @@
 {
-  lib,
-  stdenv,
-  fetchFromGitHub,
   bencode,
   catch2,
   cli11,
   cmake,
   ctre,
   expected-lite,
+  fetchFromGitHub,
   fmt,
   gsl-lite,
   howard-hinnant-date,
-  yaml-cpp,
+  lib,
   ninja,
   nlohmann_json,
   openssl,
   re2,
   sigslot,
+  stdenv,
+  tbb,
+  yaml-cpp,
 }:
 
 stdenv.mkDerivation rec {
@@ -55,10 +56,6 @@ stdenv.mkDerivation rec {
   ];
   sourceRoot = "torrenttools";
 
-  patches = [
-    ./fmt-9.patch
-  ];
-
   postUnpack = ''
     cp -pr cliprogress torrenttools/external/cliprogress
     cp -pr dottorrent torrenttools/external/dottorrent
@@ -66,6 +63,10 @@ stdenv.mkDerivation rec {
     chmod -R u+w -- "$sourceRoot"
   '';
 
+  patches = [
+    ./fmt-9.patch
+  ];
+
   nativeBuildInputs = [
     cmake
     ninja
@@ -80,20 +81,22 @@ stdenv.mkDerivation rec {
     fmt
     gsl-lite
     howard-hinnant-date
-    yaml-cpp
     nlohmann_json
     openssl
     re2
     sigslot
+    tbb
+    yaml-cpp
   ];
 
-  cmakeFlags = [
-    "-DTORRENTTOOLS_BUILD_TESTS:BOOL=ON"
-    "-DTORRENTTOOLS_TBB:BOOL=OFF" # Our TBB doesn't expose a CMake module.
-  ];
+  cmakeFlags = [ (lib.cmakeBool "TORRENTTOOLS_BUILD_TESTS" true) ];
 
   doCheck = true;
 
+  postInstall = ''
+    rm -rf $out/etc
+  '';
+
   meta = with lib; {
     description = "CLI tool for creating, inspecting and modifying BitTorrent metafiles";
     homepage = "https://github.com/fbdtemme/torrenttools";
