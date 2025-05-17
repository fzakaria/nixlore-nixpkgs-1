From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/13] python3Packages.mayavi: 4.8.2 -> 4.8.3
Date: Sat, 17 May 2025 12:10:16 +0000
Message-ID: <407910.patch.4af82b71e9a4@nixpkgs.nixlore.dev>
In-Reply-To: <407910@nixpkgs.nixlore.dev>
References: <407910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407910/commits/4af82b71e9a4912bb892b4567e6bf29c654cd4cf
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mayavi/default.nix | 11 +++++++----
 pkgs/top-level/python-packages.nix                 |  4 +---
 2 files changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/mayavi/default.nix b/pkgs/development/python-modules/mayavi/default.nix
index 540b401fcbe6..975e3009a5e0 100644
--- a/pkgs/development/python-modules/mayavi/default.nix
+++ b/pkgs/development/python-modules/mayavi/default.nix
@@ -4,7 +4,7 @@
   buildPythonPackage,
   envisage,
   fetchPypi,
-  numpy_1,
+  numpy,
   packaging,
   pyface,
   pygments,
@@ -18,14 +18,14 @@
 
 buildPythonPackage rec {
   pname = "mayavi";
-  version = "4.8.2";
+  version = "4.8.3";
   format = "setuptools";
 
   disabled = pythonOlder "3.8";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-sQ/pFF8hxI5JAvDnRrNgOzy2lNEUVlFaRoIPIaCnQik=";
+    hash = "sha256-72nMvfWPIPGzlJMNXjoW3aSxo5rcvHb3mr0mSD0prPU=";
   };
 
   nativeBuildInputs = [ wrapQtAppsHook ];
@@ -33,7 +33,7 @@ buildPythonPackage rec {
   propagatedBuildInputs = [
     apptools
     envisage
-    numpy_1
+    numpy
     packaging
     pyface
     pygments
@@ -53,6 +53,9 @@ buildPythonPackage rec {
     makeWrapperArgs+=("''${qtWrapperArgs[@]}")
   '';
 
+  # stripping the ico file on macos cause segfault
+  stripExclude = [ "*.ico" ];
+
   meta = with lib; {
     description = "3D visualization of scientific data in Python";
     homepage = "https://github.com/enthought/mayavi";
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0c108925611c..83f3a52e294e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8623,12 +8623,10 @@ self: super: with self; {
 
   mayavi = pkgs.libsForQt5.callPackage ../development/python-modules/mayavi {
     inherit buildPythonPackage pythonOlder pythonAtLeast;
-    # when next release contains numpy2 support unpin
-    # https://github.com/enthought/mayavi/pull/1315
     inherit (self)
       pyface
       pygments
-      numpy_1
+      numpy
       packaging
       vtk
       traitsui
