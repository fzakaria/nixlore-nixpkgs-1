From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mapnik: modernize
Date: Fri, 14 Mar 2025 12:08:02 +0000
Message-ID: <389789.patch.548007d25427@nixpkgs.nixlore.dev>
In-Reply-To: <389789@nixpkgs.nixlore.dev>
References: <389789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389789/commits/548007d25427707fc2c0e8ec0a66ab45800f6b49
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/mapnik/default.nix | 24 +++++++++----------
 1 file changed, 11 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/libraries/mapnik/default.nix b/pkgs/development/libraries/mapnik/default.nix
index 6e85baaba2d0..ccacac8307dc 100644
--- a/pkgs/development/libraries/mapnik/default.nix
+++ b/pkgs/development/libraries/mapnik/default.nix
@@ -27,14 +27,14 @@
   sparsehash,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "mapnik";
   version = "4.0.6";
 
   src = fetchFromGitHub {
     owner = "mapnik";
     repo = "mapnik";
-    rev = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-VetVEX9B8Q9zTDfI3PksaybM4qnvdNVgVxH+Rahmc64=";
     fetchSubmodules = true;
   };
@@ -118,22 +118,20 @@ stdenv.mkDerivation rec {
   '';
 
   preInstall = ''
-    mkdir -p $out/bin
-    cp ../utils/mapnik-config/mapnik-config $out/bin/mapnik-config
+    install -Dm755 ../utils/mapnik-config/mapnik-config -t $out/bin
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Open source toolkit for developing mapping applications";
     homepage = "https://mapnik.org";
     maintainers =
-      with maintainers;
-      teams.geospatial.members
-      ++ [
+      lib.teams.geospatial.members
+      ++ (with lib.maintainers; [
         hrdinka
         hummeltech
-      ];
-    license = licenses.lgpl21Plus;
-    platforms = platforms.all;
+      ]);
+    license = lib.licenses.lgpl21Plus;
+    platforms = lib.platforms.all;
 
     # 29-03-2025: On darwin, the libc++ standard library is used to compile C++ programs.
     # 29-03-2025: Since the base template for `std::char_traits` was removed in LLVM 19,
@@ -143,6 +141,6 @@ stdenv.mkDerivation rec {
     #
     # 29-03-2025: See https://github.com/mapnik/mapnik/issues/4499 for more information
     # 29-03-2025: and a Minimal Reproducible Example.
-    badPlatforms = platforms.darwin;
+    badPlatforms = lib.platforms.darwin;
   };
-}
+})
