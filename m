From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python312Packages.napari: 0.5.5 -> 0.5.6
Date: Sun, 16 Feb 2025 10:50:48 +0000
Message-ID: <382536.patch.aaf1eed950fd@nixpkgs.nixlore.dev>
In-Reply-To: <382536@nixpkgs.nixlore.dev>
References: <382536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382536/commits/aaf1eed950fdb4008cc173a987786810b89f16b5
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/napari/napari/compare/refs/tags/v0.5.5...v0.5.6

Changelog: https://github.com/napari/napari/releases/tag/v0.5.6
---
 .../python-modules/napari/default.nix         | 35 ++++++++++---------
 1 file changed, 19 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/napari/default.nix b/pkgs/development/python-modules/napari/default.nix
index 58518cab487f..e68941e7d37d 100644
--- a/pkgs/development/python-modules/napari/default.nix
+++ b/pkgs/development/python-modules/napari/default.nix
@@ -1,17 +1,26 @@
 {
   lib,
+  mkDerivationWith,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+  setuptools-scm,
+
+  # nativeBuildInputs
+  wrapQtAppsHook,
+
+  # dependencies
   app-model,
   appdirs,
-  buildPythonPackage,
   cachey,
   certifi,
   dask,
   docstring-parser,
-  fetchFromGitHub,
   imageio,
   jsonschema,
   magicgui,
-  mkDerivationWith,
   napari-console,
   napari-npe2,
   napari-svg,
@@ -22,34 +31,28 @@
   psutil,
   pydantic,
   pyopengl,
-  pythonOlder,
   pyyaml,
   scikit-image,
   scipy,
-  setuptools,
-  setuptools-scm,
   superqt,
   tifffile,
   toolz,
   tqdm,
   typing-extensions,
   vispy,
-  wrapQtAppsHook,
   wrapt,
 }:
 
 mkDerivationWith buildPythonPackage rec {
   pname = "napari";
-  version = "0.5.5";
+  version = "0.5.6";
   pyproject = true;
 
-  disabled = pythonOlder "3.9";
-
   src = fetchFromGitHub {
     owner = "napari";
     repo = "napari";
     tag = "v${version}";
-    hash = "sha256-lNBmW1pzPzgAbMLb2XaIOIa/oNDvHAe+vAP1RKWoNxM=";
+    hash = "sha256-nMGqsgE3IXyC8lcM9+3U7ytEgDeYsFEbkgByHI4xI0E=";
   };
 
   postPatch = ''
@@ -64,7 +67,7 @@ mkDerivationWith buildPythonPackage rec {
 
   nativeBuildInputs = [ wrapQtAppsHook ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     app-model
     appdirs
     cachey
@@ -102,11 +105,11 @@ mkDerivationWith buildPythonPackage rec {
     wrapQtApp $out/bin/napari
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Fast, interactive, multi-dimensional image viewer";
     homepage = "https://github.com/napari/napari";
-    changelog = "https://github.com/napari/napari/releases/tag/${src.tag}";
-    license = licenses.bsd3;
-    maintainers = with maintainers; [ SomeoneSerge ];
+    changelog = "https://github.com/napari/napari/releases/tag/v${version}";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ SomeoneSerge ];
   };
 }
