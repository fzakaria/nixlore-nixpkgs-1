From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] galaxis: refactor
Date: Sun, 03 Mar 2024 00:40:13 +0000
Message-ID: <292924.patch.f36dd24429ad@nixpkgs.nixlore.dev>
In-Reply-To: <292924@nixpkgs.nixlore.dev>
References: <292924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292924/commits/f36dd24429ad2b07844bd67b05d3c5e739f248f9
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- finalAttrs design pattern
- get sources from gitlab
  - and adapt the expression accordingly
- get rid of global with
- split outputs
- set strictDeps
- custom installPhase
---
 pkgs/by-name/ga/galaxis/package.nix | 66 ++++++++++++++++++++---------
 1 file changed, 46 insertions(+), 20 deletions(-)

diff --git a/pkgs/by-name/ga/galaxis/package.nix b/pkgs/by-name/ga/galaxis/package.nix
index a3847e73c8da..d0d0baf0351a 100644
--- a/pkgs/by-name/ga/galaxis/package.nix
+++ b/pkgs/by-name/ga/galaxis/package.nix
@@ -1,28 +1,53 @@
-{ lib, stdenv, fetchurl, ncurses, xmlto }:
-
-with lib;
-stdenv.mkDerivation rec {
+{ lib
+, docbook_xsl
+, fetchFromGitLab
+, ncurses
+, stdenv
+, xmlto
+}:
 
+stdenv.mkDerivation (finalAttrs: {
   pname = "galaxis";
   version = "1.10";
 
-  src = fetchurl{
-    url = "http://www.catb.org/~esr/galaxis/${pname}-${version}.tar.gz";
-    sha256 = "1181x3z4r0794v2bkpigb5fablw1nayj42wvhy2am79p7j1iqq5r";
+  src = fetchFromGitLab {
+    owner = "esr";
+    repo = "galaxis";
+    rev = finalAttrs.version;
+    hash = "sha256-l49JEFAyiNvQJ1qimXzd5WL5jFHaFsu7RJe8Xfp3uWw=";
   };
 
-  buildInputs = [ ncurses xmlto ];
+  outputs = [ "out" "man" ];
 
-  patchPhase = ''
-    sed -i\
-     -e 's|^install: galaxis\.6 uninstall|install: galaxis.6|'\
-     -e 's|usr/||g' -e 's|ROOT|DESTDIR|g'\
-     -e 's|install -m 755 -o 0 -g 0|install -m 755|' Makefile
-  '';
+  nativeBuildInputs = [
+    docbook_xsl
+    xmlto
+  ];
+
+  buildInputs = [
+    ncurses
+  ];
+
+  strictDeps = true;
 
-  dontConfigure = true;
+  makeFlags = [
+    "CC=${stdenv.cc.targetPrefix}cc"
+    "galaxis"
+    "galaxis.6"
+  ];
 
-  makeFlags = [ "DESTDIR=$(out)" ];
+  postPatch = ''
+    sed -i -E '/[[:space:]]*xmlto/ s|xmlto|xmlto --skip-validation|' Makefile
+  '';
+
+  # This is better than sed-patch the Makefile
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/bin $man/share/man/man6
+    install -Dm755 galaxis -t $out/bin/
+    install -Dm644 galaxis.6 -t $man/share/man/man6
+    runHook postInstall
+  '';
 
   meta = {
     description = "Rescue lifeboats lost in interstellar space";
@@ -40,8 +65,9 @@ stdenv.mkDerivation rec {
       game's simpler deductions.
     '';
     homepage = "http://catb.org/~esr/galaxis/";
-    license = licenses.gpl2;
-    maintainers = [ maintainers.AndersonTorres ];
-    platforms = platforms.linux;
+    license = with lib.licenses; [ gpl2Plus ];
+    mainProgram = "galaxis";
+    maintainers = with lib.maintainers; [ AndersonTorres ];
+    platforms = lib.platforms.linux;
   };
-}
+})
