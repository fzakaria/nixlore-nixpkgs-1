From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.carbon: patch cf.readfp
Date: Wed, 25 Sep 2024 07:35:43 +0000
Message-ID: <344373.patch.62745dce54ae@nixpkgs.nixlore.dev>
In-Reply-To: <344373@nixpkgs.nixlore.dev>
References: <344373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344373/commits/62745dce54aeee84fcdabdaefeb1329899c419fe
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- refactor
- add pythonImportsCheck
---
 .../python-modules/carbon/default.nix         | 38 ++++++++++++++-----
 1 file changed, 28 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/carbon/default.nix b/pkgs/development/python-modules/carbon/default.nix
index 74440cc504de..4b253740d6d6 100644
--- a/pkgs/development/python-modules/carbon/default.nix
+++ b/pkgs/development/python-modules/carbon/default.nix
@@ -1,19 +1,24 @@
 {
   lib,
   buildPythonPackage,
+  cachetools,
   fetchPypi,
+  nixosTests,
+  pytestCheckHook,
+  pythonOlder,
+  setuptools,
   twisted,
-  whisper,
   txamqp,
-  cachetools,
   urllib3,
-  nixosTests,
+  whisper,
 }:
 
 buildPythonPackage rec {
   pname = "carbon";
   version = "1.1.10";
-  format = "setuptools";
+  pyproject = true;
+
+  disabled = pythonOlder "3.10";
 
   src = fetchPypi {
     inherit pname version;
@@ -21,28 +26,41 @@ buildPythonPackage rec {
   };
 
   # Carbon-s default installation is /opt/graphite. This env variable ensures
-  # carbon is installed as a regular python module.
+  # carbon is installed as a regular Python module.
   GRAPHITE_NO_PREFIX = "True";
 
-  propagatedBuildInputs = [
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail "cf.readfp(f, 'setup.cfg')" "cf.read(f, 'setup.cfg')"
+  '';
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    cachetools
     twisted
-    whisper
     txamqp
-    cachetools
     urllib3
+    whisper
   ];
 
+  # Tests are not shipped with PyPI
+  doCheck = false;
+
   passthru.tests = {
     inherit (nixosTests) graphite;
   };
 
+  pythonImportsCheck = [ "carbon" ];
+
   meta = with lib; {
-    homepage = "http://graphiteapp.org/";
     description = "Backend data caching and persistence daemon for Graphite";
+    homepage = "https://github.com/graphite-project/carbon";
+    changelog = "https://github.com/graphite-project/carbon/releases/tag/${version}";
+    license = licenses.asl20;
     maintainers = with maintainers; [
       offline
       basvandijk
     ];
-    license = licenses.asl20;
   };
 }
