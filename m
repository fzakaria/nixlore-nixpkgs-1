From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] geometry: unstable-2021-07-07 -> 4.1.0
Date: Mon, 24 Mar 2025 10:35:03 +0000
Message-ID: <392675.patch.2388eba6560f@nixpkgs.nixlore.dev>
In-Reply-To: <392675@nixpkgs.nixlore.dev>
References: <392675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392675/commits/2388eba6560fdbc4be43193f614f040bfb8aa565
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../octave-modules/geometry/default.nix         | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/octave-modules/geometry/default.nix b/pkgs/development/octave-modules/geometry/default.nix
index 27f0c320d4dc..0c96de45108b 100644
--- a/pkgs/development/octave-modules/geometry/default.nix
+++ b/pkgs/development/octave-modules/geometry/default.nix
@@ -1,18 +1,18 @@
 {
   buildOctavePackage,
   lib,
-  fetchhg,
+  fetchzip,
   matgeom,
+  stdenv,
 }:
 
 buildOctavePackage rec {
   pname = "geometry";
-  version = "unstable-2021-07-07";
+  version = "4.1.0";
 
-  src = fetchhg {
-    url = "http://hg.code.sf.net/p/octave/${pname}";
-    rev = "04965cda30b5f9e51774194c67879e7336df1710";
-    sha256 = "sha256-ECysYOJMF4gPiCFung9hFSlyyO60X3MGirQ9FlYDix8=";
+  src = fetchzip {
+    url = "https://downloads.sourceforge.net/project/octave/Octave%20Forge%20Packages/Individual%20Package%20Releases/geometry-${version}.tar.gz";
+    sha256 = "sha256-Gru+wDm8TzAMrN49Jj7d7vj7sUrxPTbGbwmterwQAAw";
   };
 
   requiredOctavePackages = [
@@ -20,11 +20,14 @@ buildOctavePackage rec {
   ];
 
   meta = with lib; {
-    homepage = "https://octave.sourceforge.io/geometry/index.html";
+    homepage = "https://gnu-octave.github.io/packages/geometry/";
     license = with licenses; [
       gpl3Plus
       boost
     ];
+    # Build error on macOS
+    # ./martinez.h:40:30: error: no template named 'binary_function'; did you mean '__binary_function'?
+    broken = stdenv.hostPlatform.isDarwin;
     maintainers = with maintainers; [ KarlJoad ];
     description = "Library for extending MatGeom functionality";
   };
