From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] anthy: don't include stdenv in $out closure
Date: Fri, 28 Mar 2025 22:22:00 +0000
Message-ID: <394127.patch.f22a454e6dc7@nixpkgs.nixlore.dev>
In-Reply-To: <394127@nixpkgs.nixlore.dev>
References: <394127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394127/commits/f22a454e6dc79d8fe39deb0e7913a7851b1da5c8
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/anthy/package.nix | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/an/anthy/package.nix b/pkgs/by-name/an/anthy/package.nix
index 8774882dfbcc..d73943b75879 100644
--- a/pkgs/by-name/an/anthy/package.nix
+++ b/pkgs/by-name/an/anthy/package.nix
@@ -11,10 +11,10 @@ stdenv.mkDerivation rec {
 
   postPatch = lib.optionalString (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     # for cross builds, copy build tools from the native package
-    cp -r "${buildPackages.anthy}"/lib/internals/{mkdepgraph,.libs} depgraph/
-    cp -r "${buildPackages.anthy}"/lib/internals/{mkworddic,.libs} mkworddic/
-    cp -r "${buildPackages.anthy}"/lib/internals/{calctrans,.libs} calctrans/
-    cp -r "${buildPackages.anthy}"/lib/internals/{mkfiledic,.libs} mkanthydic/
+    cp -r "${buildPackages.anthy.dev}"/lib/internals/{mkdepgraph,.libs} depgraph/
+    cp -r "${buildPackages.anthy.dev}"/lib/internals/{mkworddic,.libs} mkworddic/
+    cp -r "${buildPackages.anthy.dev}"/lib/internals/{calctrans,.libs} calctrans/
+    cp -r "${buildPackages.anthy.dev}"/lib/internals/{mkfiledic,.libs} mkanthydic/
     substituteInPlace mkworddic/Makefile.in \
       --replace-fail 'anthy.wdic : mkworddic' 'anthy.wdic : ' \
       --replace-fail 'all: ' 'all: anthy.wdic #'
@@ -30,6 +30,11 @@ stdenv.mkDerivation rec {
       --replace-fail 'all-am: Makefile $(PROGRAMS) $(SCRIPTS) $(DATA)' 'all-am: $(DATA)'
   '';
 
+  outputs = [
+    "out"
+    "dev"
+  ];
+
   meta = with lib; {
     description = "Hiragana text to Kana Kanji mixed text Japanese input method";
     homepage = "https://anthy.osdn.jp/";
@@ -39,8 +44,9 @@ stdenv.mkDerivation rec {
   };
 
   postFixup = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
-    mkdir "$out/lib/internals"
-    cp -r depgraph/{mkdepgraph,.libs} mkworddic/{mkworddic,.libs} calctrans/{calctrans,.libs} mkanthydic/{mkfiledic,.libs} "$out/lib/internals"
+    # not relevant for installed package
+    mkdir "$dev/lib/internals"
+    cp -r depgraph/{mkdepgraph,.libs} mkworddic/{mkworddic,.libs} calctrans/{calctrans,.libs} mkanthydic/{mkfiledic,.libs} "$dev/lib/internals"
   '';
 
   src = fetchurl {
