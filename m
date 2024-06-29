From: "Anomalocaridid" <29845794+Anomalocaridid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pysolfc: 2.21.0 -> 3.0.0
Date: Sat, 29 Jun 2024 20:29:14 +0000
Message-ID: <323445.patch.b51ec2511c2e@nixpkgs.nixlore.dev>
In-Reply-To: <323445@nixpkgs.nixlore.dev>
References: <323445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323445/commits/b51ec2511c2e5af815fa02c272b3fba5868e14cb
X-GitHub-Login: Anomalocaridid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/pysolfc/default.nix | 81 ++++++++++++++++++++++++++--------
 1 file changed, 62 insertions(+), 19 deletions(-)

diff --git a/pkgs/games/pysolfc/default.nix b/pkgs/games/pysolfc/default.nix
index fc0f95f6d831..cff2915093e5 100644
--- a/pkgs/games/pysolfc/default.nix
+++ b/pkgs/games/pysolfc/default.nix
@@ -1,31 +1,57 @@
-{ lib
-, fetchzip
-, buildPythonApplication
-, python3Packages
-, desktop-file-utils
-, freecell-solver
+{
+  lib,
+  stdenv,
+  fetchzip,
+  python311Packages,
+  desktop-file-utils,
+  freecell-solver,
+  black-hole-solver,
+  _experimental-update-script-combinators,
+  gitUpdater,
 }:
 
-buildPythonApplication rec {
+python311Packages.buildPythonApplication rec {
   pname = "pysolfc";
-  version = "2.21.0";
+  version = "3.0.0";
 
   src = fetchzip {
     url = "mirror://sourceforge/pysolfc/PySolFC-${version}.tar.xz";
-    hash = "sha256-Deye7KML5G6RZkth2veVgPOWZI8gnusEvszlrPTAhag=";
+    hash = "sha256-LPOm83K4bdzmmQskmAnSyYpz+5y9ktQAhYCkXpODYKI=";
   };
 
-  cardsets = fetchzip {
-    url = "mirror://sourceforge/pysolfc/PySolFC-Cardsets-2.2.tar.bz2";
-    hash = "sha256-mWJ0l9rvn9KeZ9rCWy7VjngJzJtSQSmG8zGcYFE4yM0=";
+  cardsets = stdenv.mkDerivation rec {
+    pname = "pysol-cardsets";
+    version = "3.0";
+
+    src = fetchzip {
+      url = "mirror://sourceforge/pysolfc/PySolFC-Cardsets-${version}.tar.bz2";
+      hash = "sha256-UP0dQjoZJg+iSKVOrWbkLj1KCzMWws8ZBVSBLly1a/Y=";
+    };
+
+    installPhase = ''
+      runHook preInstall
+      cp -r $src $out
+      runHook postInstall
+    '';
   };
 
-  music = fetchzip {
-    url = "mirror://sourceforge/pysolfc/pysol-music-4.50.tar.xz";
-    hash = "sha256-sOl5U98aIorrQHJRy34s0HHaSW8hMUE7q84FMQAj5Yg=";
+  music = stdenv.mkDerivation rec {
+    pname = "pysol-music";
+    version = "4.50";
+
+    src = fetchzip {
+      url = "mirror://sourceforge/pysolfc/pysol-music-${version}.tar.xz";
+      hash = "sha256-sOl5U98aIorrQHJRy34s0HHaSW8hMUE7q84FMQAj5Yg=";
+    };
+
+    installPhase = ''
+      runHook preInstall
+      cp -r $src $out
+      runHook postInstall
+    '';
   };
 
-  propagatedBuildInputs = with python3Packages; [
+  propagatedBuildInputs = with python311Packages; [
     tkinter
     six
     random2
@@ -36,12 +62,11 @@ buildPythonApplication rec {
     # optional :
     pygame
     freecell-solver
+    black-hole-solver
     pillow
   ];
 
-  patches = [
-    ./pysolfc-datadir.patch
-  ];
+  patches = [ ./pysolfc-datadir.patch ];
 
   nativeBuildInputs = [ desktop-file-utils ];
   postPatch = ''
@@ -58,6 +83,24 @@ buildPythonApplication rec {
   # No tests in archive
   doCheck = false;
 
+  passthru.updateScript = _experimental-update-script-combinators.sequence (
+    # Needed in order to work around requirement that only one updater with features enabled is in sequence
+    map (updater: updater.command) [
+      (gitUpdater {
+        url = "https://github.com/shlomif/PySolFC.git";
+        rev-prefix = "pysolfc-";
+      })
+      (gitUpdater {
+        url = "https://github.com/shlomif/PySolFC-CardSets.git";
+        attrPath = "pysolfc.cardsets";
+      })
+      (gitUpdater {
+        url = "https://github.com/shlomif/pysol-music.git";
+        attrPath = "pysolfc.music";
+      })
+    ]
+  );
+
   meta = with lib; {
     description = "A collection of more than 1000 solitaire card games";
     mainProgram = "pysol.py";
