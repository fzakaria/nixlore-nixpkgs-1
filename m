From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_framac:_29.0_(Copper)_=E2=86=92_30.0_(Zinc)?=
Date: Mon, 03 Mar 2025 08:22:04 +0000
Message-ID: <386642.patch.d839246b1c73@nixpkgs.nixlore.dev>
In-Reply-To: <386642@nixpkgs.nixlore.dev>
References: <386642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386642/commits/d839246b1c7396ca96c94e592f83816e8ca3b7d5
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/framac/package.nix | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/fr/framac/package.nix b/pkgs/by-name/fr/framac/package.nix
index f145ecf98588..d600835c11e4 100644
--- a/pkgs/by-name/fr/framac/package.nix
+++ b/pkgs/by-name/fr/framac/package.nix
@@ -46,19 +46,19 @@ in
 
 stdenv.mkDerivation rec {
   pname = "frama-c";
-  version = "29.0";
-  slang = "Copper";
+  version = "30.0";
+  slang = "Zinc";
 
   src = fetchurl {
     url = "https://frama-c.com/download/frama-c-${version}-${slang}.tar.gz";
-    hash = "sha256-0vuzuND/g5RYcunm+iWOk0pwY2DmmNrjtNX5ca3fdJM=";
+    hash = "sha256-OsD5lSYeyCmnvQQr9w/CmsY3kCnrnfMLzARHSOtNKlY=";
   };
 
   preConfigure = ''
-    substituteInPlace src/dune --replace " bytes " " "
+    substituteInPlace src/dune --replace-warn " bytes " " "
   '';
 
-  postConfigure = "patchShebangs src/plugins/eva/gen-api.sh";
+  postConfigure = "patchShebangs ivette/api.sh";
 
   strictDeps = true;
 
@@ -74,11 +74,9 @@ stdenv.mkDerivation rec {
   buildInputs = with ocamlPackages; [
     dune-site
     dune-configurator
-    ltl2ba
     ocamlgraph
     yojson
     menhirLib
-    camlzip
     lablgtk3
     lablgtk3-sourceview3
     coq
@@ -89,7 +87,6 @@ stdenv.mkDerivation rec {
     mlgmpidl
     doxygen
     ppx_deriving
-    ppx_import
     ppx_deriving_yaml
     ppx_deriving_yojson
     gdk-pixbuf
