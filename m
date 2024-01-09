From: "Valter Nazianzeno" <manipuladordedados@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] emilua: 0.5.1 -> 0.6.0
Date: Tue, 09 Jan 2024 19:03:46 +0000
Message-ID: <279880.patch.1bc446be2c39@nixpkgs.nixlore.dev>
In-Reply-To: <279880@nixpkgs.nixlore.dev>
References: <279880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279880/commits/1bc446be2c394c91ab577aecfb6b93ff868be52b
X-GitHub-Login: manipuladordedados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/emilua/default.nix           | 28 +++++++++----------
 1 file changed, 14 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/interpreters/emilua/default.nix b/pkgs/development/interpreters/emilua/default.nix
index a278207f821e..bd01b4cadc97 100644
--- a/pkgs/development/interpreters/emilua/default.nix
+++ b/pkgs/development/interpreters/emilua/default.nix
@@ -21,7 +21,7 @@
 , cmake
 , asciidoctor
 }:
- 
+
 let
   trial-protocol-wrap = fetchFromGitHub {
       owner = "breese";
@@ -34,14 +34,14 @@ in
 stdenv.mkDerivation rec {
   pname = "emilua";
   version = "0.6.0";
- 
+
   src = fetchFromGitLab {
       owner = "emilua";
       repo = "emilua";
       rev = "v${version}";
       hash = "sha256-cW2b+jUQT60hCCirBzxZltzA7KvBihnzWNPkKDID6kU=";
   };
- 
+
   buildInputs = [
     luajit_openresty
     boost182
@@ -54,7 +54,7 @@ stdenv.mkDerivation rec {
     openssl
     cereal
   ];
- 
+
   nativeBuildInputs = [
     re2c
     gperf
@@ -65,34 +65,34 @@ stdenv.mkDerivation rec {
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
-	(lib.mesonBool "enable_file_io" true)
-	(lib.mesonBool "enable_io_uring" true)
-	(lib.mesonBool "enable_tests" true)
-	(lib.mesonBool "enable_manpages" true)
+	  (lib.mesonBool "enable_file_io" true)
+	  (lib.mesonBool "enable_io_uring" true)
+	  (lib.mesonBool "enable_tests" true)
+    (lib.mesonBool "enable_manpages" true)
     (lib.mesonOption "version_suffix" "-nixpkgs1")
   ];
- 
+
   postPatch = ''
     pushd subprojects
     cp -r ${trial-protocol-wrap} trial-protocol
     chmod +w trial-protocol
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
