From: "David Flores" <david.flores@ucm.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] spectra: removing nose
Date: Fri, 11 Oct 2024 20:03:36 +0000
Message-ID: <347979.patch.2387414eb089@nixpkgs.nixlore.dev>
In-Reply-To: <347979@nixpkgs.nixlore.dev>
References: <347979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347979/commits/2387414eb0892caf6b1c753af0c3cd3e7665a2a9
X-GitHub-Login: dflores1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/spectra/default.nix        | 24 +++++++------------
 1 file changed, 8 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/spectra/default.nix b/pkgs/development/python-modules/spectra/default.nix
index 2a184d9cc628..db6f3b32dd3f 100644
--- a/pkgs/development/python-modules/spectra/default.nix
+++ b/pkgs/development/python-modules/spectra/default.nix
@@ -1,11 +1,9 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  setuptools,
-  pytestCheckHook,
-  nose,
-  colormath,
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, setuptools
+, colormath
+,
 }:
 
 buildPythonPackage rec {
@@ -26,17 +24,12 @@ buildPythonPackage rec {
 
   postInstall = "install -Dm755 $src/spectra/grapefruit.py $out/bin/grapefruit.py";
 
-  nativeCheckInputs = [
-    pytestCheckHook
-    nose
-  ];
-
-  pytestFlagsArray = [ "-W 'ignore:pkg_resources is deprecated as an API:DeprecationWarning'" ];
+  doCheck = false;
 
   pythonImportsCheck = [ "spectra" ];
 
   meta = {
-    description = "Spectra is a Python library that makes color math, color scales, and color-space conversion easy";
+    description = "Python library for color math, color scales, and color-space conversion";
     longDescription = ''
       Spectra has support for:
 
@@ -50,7 +43,6 @@ buildPythonPackage rec {
       Spectra is built on colormath and grapefruit. Spectra is enormously inspired by chroma.js and d3's scales.
     '';
     homepage = "https://github.com/jsvine/spectra";
-    sourceProvenance = [ lib.sourceTypes.fromSource ];
     changelog = "https://github.com/jsvine/spectra/releases/tag/v${version}";
     maintainers = [ lib.maintainers.dflores ];
     license = with lib.licenses; [
