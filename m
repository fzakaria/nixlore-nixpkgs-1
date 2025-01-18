From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.django-dynamic-preferences: 1.15.0 -> 1.17.0
Date: Sat, 18 Jan 2025 08:36:05 +0000
Message-ID: <374752.patch.aa82cc1d5998@nixpkgs.nixlore.dev>
In-Reply-To: <374752@nixpkgs.nixlore.dev>
References: <374752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374752/commits/aa82cc1d59985aa96eeb5819f6adf382f0fd99b5
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/agateblue/django-dynamic-preferences/compare/refs/tags/1.15.0...1.17.0

Changelog: https://github.com/agateblue/django-dynamic-preferences/blob/1.17.0/HISTORY.rst
---
 .../django-dynamic-preferences/default.nix    | 38 +++++++++----------
 1 file changed, 18 insertions(+), 20 deletions(-)

diff --git a/pkgs/development/python-modules/django-dynamic-preferences/default.nix b/pkgs/development/python-modules/django-dynamic-preferences/default.nix
index 1efb444ef24b..d0bd44d36a4b 100644
--- a/pkgs/development/python-modules/django-dynamic-preferences/default.nix
+++ b/pkgs/development/python-modules/django-dynamic-preferences/default.nix
@@ -1,38 +1,39 @@
 {
   lib,
   buildPythonPackage,
-  fetchFromGitHub,
-  pythonOlder,
-
-  # dependencies
+  distutils,
   django,
-  persisting-theory,
-  six,
-
-  # tests
   djangorestframework,
+  fetchFromGitHub,
+  persisting-theory,
   pytest-django,
   pytestCheckHook,
+  pythonOlder,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "django-dynamic-preferences";
-  version = "1.15.0";
-  format = "setuptools";
+  version = "1.17.0";
+  pyproject = true;
+
+  disabled = pythonOlder "3.9";
 
   src = fetchFromGitHub {
     owner = "agateblue";
     repo = "django-dynamic-preferences";
     tag = version;
-    hash = "sha256-S0PAlSrMOQ68mX548pZzARfau/lytXWC4S5uVO1rUmo=";
+    hash = "sha256-irnwoWqQQxPueglI86ZIOt8wZcEHneY3eyATBXOuk9Y=";
   };
 
+  build-system = [
+    setuptools
+    distutils
+  ];
+
   buildInputs = [ django ];
 
-  propagatedBuildInputs = [
-    six
-    persisting-theory
-  ];
+  dependencies = [ persisting-theory ];
 
   nativeCheckInputs = [
     djangorestframework
@@ -42,15 +43,12 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "dynamic_preferences" ];
 
-  # Remove once https://github.com/agateblue/django-dynamic-preferences/issues/309 is fixed
-  doCheck = pythonOlder "3.12";
-
   env.DJANGO_SETTINGS = "tests.settings";
 
   meta = with lib; {
-    changelog = "https://github.com/agateblue/django-dynamic-preferences/blob/${version}/HISTORY.rst";
-    homepage = "https://github.com/EliotBerriot/django-dynamic-preferences";
     description = "Dynamic global and instance settings for your django project";
+    changelog = "https://github.com/agateblue/django-dynamic-preferences/blob/${version}/HISTORY.rst";
+    homepage = "https://github.com/agateblue/django-dynamic-preferences";
     license = licenses.bsd3;
     maintainers = with maintainers; [ mmai ];
   };
