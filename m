From: "Marco Rebhan" <me@dblsaiko.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] cplex: use autoPatchelfHook
Date: Mon, 16 Dec 2024 16:18:47 +0000
Message-ID: <365641.patch.019d754134f2@nixpkgs.nixlore.dev>
In-Reply-To: <365641@nixpkgs.nixlore.dev>
References: <365641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365641/commits/019d754134f23da1898f9a9fb097c5c040d57166
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a4f8586a70208c5c579d80dea03910f91771bd86)
---
 .../applications/science/math/cplex/default.nix | 17 +++--------------
 1 file changed, 3 insertions(+), 14 deletions(-)

diff --git a/pkgs/applications/science/math/cplex/default.nix b/pkgs/applications/science/math/cplex/default.nix
index 70f5cbbb266a..1293a3235e3c 100644
--- a/pkgs/applications/science/math/cplex/default.nix
+++ b/pkgs/applications/science/math/cplex/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, makeDesktopItem, copyDesktopItems, makeWrapper, openjdk, gtk2, xorg, glibcLocales, releasePath ? null }:
+{ lib, stdenv, autoPatchelfHook, makeDesktopItem, copyDesktopItems, makeWrapper, alsa-lib, openjdk, sqlite, unixODBC, gtk2, xorg, glibcLocales, releasePath ? null }:
 
 # To use this package, you need to download your own cplex installer from IBM
 # and override the releasePath attribute to point to the location of the file.
@@ -26,8 +26,8 @@ stdenv.mkDerivation rec {
     else
       releasePath;
 
-  nativeBuildInputs = [ copyDesktopItems makeWrapper openjdk ];
-  buildInputs = [ gtk2 xorg.libXtst glibcLocales ];
+  nativeBuildInputs = [ autoPatchelfHook copyDesktopItems makeWrapper openjdk ];
+  buildInputs = [ alsa-lib gtk2 sqlite unixODBC xorg.libXtst glibcLocales ];
 
   unpackPhase = "cp $src $name";
 
@@ -86,24 +86,13 @@ stdenv.mkDerivation rec {
 
     rm -r $out/Uninstall
 
-    interpreter=${stdenv.cc.libc}/lib/ld-linux-x86-64.so.2
-
     for pgm in $out/opl/bin/x86-64_linux/oplrun $out/opl/bin/x86-64_linux/oplrunjava $out/opl/oplide/oplide;
     do
-      patchelf --set-interpreter "$interpreter" $pgm;
       wrapProgram $pgm \
         --prefix LD_LIBRARY_PATH : $out/opl/bin/x86-64_linux:${libraryPath} \
         --set LOCALE_ARCHIVE ${glibcLocales}/lib/locale/locale-archive;
     done
 
-    for pgm in $out/cplex/bin/x86-64_linux/cplex $out/cpoptimizer/bin/x86-64_linux/cpoptimizer $out/opl/oplide/jre/bin/*;
-    do
-      if grep ELF $pgm > /dev/null;
-      then
-        patchelf --set-interpreter "$interpreter" $pgm;
-      fi
-    done
-
     runHook postFixup
   '';
 
