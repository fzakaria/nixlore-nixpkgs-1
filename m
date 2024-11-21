From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/16] chromedriver: use autoPatchelfHook, clean up deps
Date: Thu, 21 Nov 2024 15:25:10 +0000
Message-ID: <357925.patch.5754376d88c0@nixpkgs.nixlore.dev>
In-Reply-To: <357925@nixpkgs.nixlore.dev>
References: <357925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357925/commits/5754376d88c06e7a0718351ea17e9b3d3fd3f3bf
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 372fac0e5630120997c28283129c57ff9ff9379f)
---
 .../tools/selenium/chromedriver/default.nix   | 28 +++++--------------
 1 file changed, 7 insertions(+), 21 deletions(-)

diff --git a/pkgs/development/tools/selenium/chromedriver/default.nix b/pkgs/development/tools/selenium/chromedriver/default.nix
index 1cee0603e681..97564c45d890 100644
--- a/pkgs/development/tools/selenium/chromedriver/default.nix
+++ b/pkgs/development/tools/selenium/chromedriver/default.nix
@@ -1,7 +1,5 @@
-{ lib, stdenv, fetchurl, unzip, makeWrapper
-, cairo, fontconfig, freetype, gdk-pixbuf, glib
-, glibc, gtk2, libX11, nspr, nss, pango
-, libxcb, libXi, libXrender, libXext, dbus
+{ lib, stdenv, fetchurl, unzip, autoPatchelfHook
+, glib, nspr, nss, libxcb
 , testers, chromedriver
 }:
 
@@ -26,16 +24,6 @@ let
 
   spec = allSpecs.${stdenv.hostPlatform.system}
     or (throw "missing chromedriver binary for ${stdenv.hostPlatform.system}");
-
-  libs = lib.makeLibraryPath [
-    stdenv.cc.cc.lib
-    cairo fontconfig freetype
-    gdk-pixbuf glib gtk2
-    libX11 nspr nss pango libXrender
-    libxcb libXext libXi
-    dbus
-  ];
-
 in stdenv.mkDerivation rec {
   pname = "chromedriver";
   version = upstream-info.version;
@@ -45,15 +33,13 @@ in stdenv.mkDerivation rec {
     hash = spec.hash;
   };
 
-  nativeBuildInputs = [ unzip makeWrapper ];
-
-  unpackPhase = "unzip $src";
+  nativeBuildInputs = [ unzip autoPatchelfHook ];
+  buildInputs = lib.optionals (!stdenv.isDarwin) [
+    glib nspr nss libxcb
+  ];
 
   installPhase = ''
-    install -m755 -D "chromedriver-${spec.system}/chromedriver" $out/bin/chromedriver
-  '' + lib.optionalString (!stdenv.isDarwin) ''
-    patchelf --set-interpreter ${glibc.out}/lib/ld-linux-x86-64.so.2 $out/bin/chromedriver
-    wrapProgram "$out/bin/chromedriver" --prefix LD_LIBRARY_PATH : "${libs}"
+    install -m555 -D "chromedriver" $out/bin/chromedriver
   '';
 
   passthru.tests.version = testers.testVersion { package = chromedriver; };
