From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/22] python312Packages.manim: update dependencies
Date: Sun, 03 Nov 2024 00:15:25 +0000
Message-ID: <353249.patch.902d5e51f095@nixpkgs.nixlore.dev>
In-Reply-To: <353249@nixpkgs.nixlore.dev>
References: <353249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353249/commits/902d5e51f095b9d866d206c2dad52e70aff749c4
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/manim/default.nix          | 29 ++++++++++---------
 1 file changed, 16 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/manim/default.nix b/pkgs/development/python-modules/manim/default.nix
index d96b03dfd35a..459f912d78b1 100644
--- a/pkgs/development/python-modules/manim/default.nix
+++ b/pkgs/development/python-modules/manim/default.nix
@@ -12,12 +12,8 @@
   texliveInfraOnly,
 
   click,
-  click-default-group,
   cloup,
-  colour,
-  grpcio,
-  grpcio-tools,
-  importlib-metadata,
+  decorator,
   isosurfaces,
   jupyterlab,
   manimpango,
@@ -25,6 +21,7 @@
   moderngl,
   moderngl-window,
   networkx,
+  notebook,
   numpy,
   pillow,
   pycairo,
@@ -37,6 +34,7 @@
   srt,
   svgelements,
   tqdm,
+  typing-extensions,
   watchdog,
 }:
 
@@ -188,7 +186,7 @@ buildPythonPackage rec {
     hash = "sha256-o+Wl3NMK6yopcsRVFtZuUE9c1GABa5d8rbQNHDJ4OiQ=";
   };
 
-  nativeBuildInputs = [
+  build-system = [
     poetry-core
   ];
 
@@ -209,16 +207,11 @@ buildPythonPackage rec {
 
   buildInputs = [ cairo ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     click
-    click-default-group
     cloup
-    colour
-    grpcio
-    grpcio-tools
-    importlib-metadata
+    decorator
     isosurfaces
-    jupyterlab
     manimpango
     mapbox-earcut
     moderngl
@@ -236,9 +229,19 @@ buildPythonPackage rec {
     srt
     svgelements
     tqdm
+    typing-extensions
     watchdog
   ];
 
+  optional-dependencies = {
+    jupyterlab = [
+      jupyterlab
+      notebook
+    ];
+    # TODO package dearpygui
+    # gui = [ dearpygui ];
+  };
+
   makeWrapperArgs = [
     "--prefix"
     "PATH"
