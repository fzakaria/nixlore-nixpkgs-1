From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.drf-ujson2: 1.7.2 -> 1.8.0
Date: Wed, 12 Feb 2025 02:05:10 +0000
Message-ID: <381331.patch.305a93a7257a@nixpkgs.nixlore.dev>
In-Reply-To: <381331@nixpkgs.nixlore.dev>
References: <381331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381331/commits/305a93a7257aa399aa1ab1cf0d5d6115b3eaa6c0
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Amertz08/drf_ujson2/releases/tag/v1.8.0
---
 .../python-modules/drf-ujson2/default.nix     | 24 ++++++++++++-------
 1 file changed, 15 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/drf-ujson2/default.nix b/pkgs/development/python-modules/drf-ujson2/default.nix
index e0a04ac41669..94be92161e00 100644
--- a/pkgs/development/python-modules/drf-ujson2/default.nix
+++ b/pkgs/development/python-modules/drf-ujson2/default.nix
@@ -2,6 +2,10 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  pythonOlder,
+
+  # build-system
+  setuptools,
 
   # dependencies
   django,
@@ -9,6 +13,7 @@
   ujson,
 
   # tests
+  pytest-cov-stub,
   pytest-django,
   pytest-mock,
   pytestCheckHook,
@@ -16,23 +21,22 @@
 
 buildPythonPackage rec {
   pname = "drf-ujson2";
-  version = "1.7.2";
-  format = "setuptools";
+  version = "1.8.0";
+  pyproject = true;
+
+  disabled = pythonOlder "3.10";
 
   src = fetchFromGitHub {
     owner = "Amertz08";
     repo = "drf_ujson2";
     tag = "v${version}";
-    hash = "sha256-kbpZN1zOXHvRPcn+Sjbelq74cWgvCUeMXZy1eFSa6rA=";
+    hash = "sha256-NtloZWsEmRbPl7pdxPQqpzIzTyyOEFO9KtZ60F7VuUQ=";
   };
 
-  postPatch = ''
-    sed -i '/--cov/d' setup.cfg
-  '';
-
-  buildInputs = [ django ];
+  build-system = [ setuptools ];
 
-  propagatedBuildInputs = [
+  dependencies = [
+    django
     djangorestframework
     ujson
   ];
@@ -40,6 +44,7 @@ buildPythonPackage rec {
   env.DJANGO_SETTINGS_MODULE = "tests.settings";
 
   nativeCheckInputs = [
+    pytest-cov-stub
     pytest-django
     pytest-mock
     pytestCheckHook
@@ -49,6 +54,7 @@ buildPythonPackage rec {
     changelog = "https://github.com/Amertz08/drf_ujson2/releases/tag/v${version}";
     description = "JSON parser and renderer using ujson for Django Rest Framework";
     homepage = "https://github.com/Amertz08/drf_ujson2";
+    license = licenses.mit;
     maintainers = with maintainers; [ hexa ];
   };
 }
