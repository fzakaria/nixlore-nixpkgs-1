From: "Ivan Mincik" <ivan.mincik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] geos: rename geos311 to geos_3_11
Date: Fri, 17 Nov 2023 16:00:13 +0000
Message-ID: <268130.patch.0d883c3cea84@nixpkgs.nixlore.dev>
In-Reply-To: <268130@nixpkgs.nixlore.dev>
References: <268130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268130/commits/0d883c3cea84a796499780d91930e7ca9633d387
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pygeos/default.nix | 4 ++--
 pkgs/development/python-modules/shapely/1.8.nix    | 8 ++++----
 pkgs/top-level/all-packages.nix                    | 2 +-
 3 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/pygeos/default.nix b/pkgs/development/python-modules/pygeos/default.nix
index 3a5759dfb67a..1e4d15c88089 100644
--- a/pkgs/development/python-modules/pygeos/default.nix
+++ b/pkgs/development/python-modules/pygeos/default.nix
@@ -2,7 +2,7 @@
 , buildPythonPackage
 , fetchPypi
 , python
-, geos311
+, geos_3_11
 , pytestCheckHook
 , cython
 , numpy
@@ -18,7 +18,7 @@ buildPythonPackage rec {
   };
 
   nativeBuildInputs = [
-    geos311 # for geos-config
+    geos_3_11 # for geos-config
     cython
   ];
 
diff --git a/pkgs/development/python-modules/shapely/1.8.nix b/pkgs/development/python-modules/shapely/1.8.nix
index 2afbdba3d79b..28a248af0bed 100644
--- a/pkgs/development/python-modules/shapely/1.8.nix
+++ b/pkgs/development/python-modules/shapely/1.8.nix
@@ -7,7 +7,7 @@
 , substituteAll
 
 , cython
-, geos311
+, geos_3_11
 , numpy
 , oldest-supported-numpy
 , setuptools
@@ -27,7 +27,7 @@ buildPythonPackage rec {
   };
 
   # Environment variable used in shapely/_buildcfg.py
-  GEOS_LIBRARY_PATH = "${geos311}/lib/libgeos_c${stdenv.hostPlatform.extensions.sharedLibrary}";
+  GEOS_LIBRARY_PATH = "${geos_3_11}/lib/libgeos_c${stdenv.hostPlatform.extensions.sharedLibrary}";
 
   patches = [
     # Patch to search form GOES .so/.dylib files in a Nix-aware way
@@ -44,14 +44,14 @@ buildPythonPackage rec {
 
   nativeBuildInputs = [
     cython
-    geos311 # for geos-config
+    geos_3_11 # for geos-config
     oldest-supported-numpy
     setuptools
     wheel
   ];
 
   buildInputs = [
-    geos311
+    geos_3_11
   ];
 
   propagatedBuildInputs = [
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 22dbd23c4d2c..8d4ec8fb573e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21455,7 +21455,7 @@ with pkgs;
 
   geos_3_9 = callPackage ../development/libraries/geos/3.9.nix { };
 
-  geos311 = callPackage ../development/libraries/geos/3.11.nix { };
+  geos_3_11 = callPackage ../development/libraries/geos/3.11.nix { };
 
   getdata = callPackage ../development/libraries/getdata { };
 
