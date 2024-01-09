From: "Valter Nazianzeno" <manipuladordedados@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] emilua: 0.5.1 -> 0.6.0
Date: Tue, 09 Jan 2024 19:03:45 +0000
Message-ID: <279880.patch.d98794fdc8bf@nixpkgs.nixlore.dev>
In-Reply-To: <279880@nixpkgs.nixlore.dev>
References: <279880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279880/commits/d98794fdc8bff03f41adf667ac84d215957210da
X-GitHub-Login: manipuladordedados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/emilua/default.nix           | 45 +++++++------------
 1 file changed, 17 insertions(+), 28 deletions(-)

diff --git a/pkgs/development/interpreters/emilua/default.nix b/pkgs/development/interpreters/emilua/default.nix
index 341888f6cda7..a278207f821e 100644
--- a/pkgs/development/interpreters/emilua/default.nix
+++ b/pkgs/development/interpreters/emilua/default.nix
@@ -21,16 +21,8 @@
 , cmake
 , asciidoctor
 }:
-
+ 
 let
-  emilua-http-wrap = fetchFromGitHub {
-      owner = "BoostGSoC14";
-      repo = "boost.http";
-      rev = "93ae527c89ffc517862e1f5f54c8a257278f1195";
-      name = "emilua-http";
-      hash = "sha256-MN29YwkTi0TJ2V+vRI9nUIxvJKsG+j3nT3o0yQB3p0o=";
-  };
-
   trial-protocol-wrap = fetchFromGitHub {
       owner = "breese";
       repo = "trial.protocol";
@@ -41,15 +33,15 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "emilua";
-  version = "0.5.1";
-
+  version = "0.6.0";
+ 
   src = fetchFromGitLab {
       owner = "emilua";
       repo = "emilua";
       rev = "v${version}";
-      hash = "sha256-5NzxZHdQGw3qLEzW/mv1sLCuqehn5pjUYkCna4PUzDQ=";
+      hash = "sha256-cW2b+jUQT60hCCirBzxZltzA7KvBihnzWNPkKDID6kU=";
   };
-
+ 
   buildInputs = [
     luajit_openresty
     boost182
@@ -62,7 +54,7 @@ stdenv.mkDerivation rec {
     openssl
     cereal
   ];
-
+ 
   nativeBuildInputs = [
     re2c
     gperf
@@ -73,37 +65,34 @@ stdenv.mkDerivation rec {
     cmake
     ninja
   ];
-
+ 
   dontUseCmakeConfigure = true;
-
+ 
   # Meson is no longer able to pick up Boost automatically.
   # https://github.com/NixOS/nixpkgs/issues/86131
   env = {
     BOOST_INCLUDEDIR = "${lib.getDev boost182}/include";
     BOOST_LIBRARYDIR = "${lib.getLib boost182}/lib";
   };
-
+ 
   mesonFlags = [
+	(lib.mesonBool "enable_file_io" true)
+	(lib.mesonBool "enable_io_uring" true)
+	(lib.mesonBool "enable_tests" true)
+	(lib.mesonBool "enable_manpages" true)
     (lib.mesonOption "version_suffix" "-nixpkgs1")
-    (lib.mesonBool "enable_http" true)
-    (lib.mesonBool "enable_file_io" true)
-    (lib.mesonBool "enable_io_uring" true)
-    (lib.mesonBool "enable_tests" true)
-    (lib.mesonBool "enable_manpages" true)
   ];
-
+ 
   postPatch = ''
     pushd subprojects
-    cp -r ${emilua-http-wrap} emilua-http
     cp -r ${trial-protocol-wrap} trial-protocol
-    chmod +w emilua-http trial-protocol
-    cp "packagefiles/emilua-http/meson.build" "emilua-http/"
+    chmod +w trial-protocol
     cp "packagefiles/trial.protocol/meson.build" "trial-protocol/"
     popd
-
+ 
     substituteInPlace src/emilua_gperf.awk  --replace '#!/usr/bin/env -S gawk --file' '#!${gawk}/bin/gawk -f'
   '';
-
+ 
   meta = with lib; {
     description = "Lua execution engine";
     homepage = "https://emilua.org/";
