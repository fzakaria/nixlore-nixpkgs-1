From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] python3Packages.django-jinja: fix build with django 5.2
Date: Sun, 06 Apr 2025 16:07:32 +0000
Message-ID: <396590.patch.58b811854cfa@nixpkgs.nixlore.dev>
In-Reply-To: <396590@nixpkgs.nixlore.dev>
References: <396590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396590/commits/58b811854cfa3b819b2a4173b1796a5076bd4f70
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also migrate to PEP517 builder and use pytest for tests.
---
 .../python-modules/django-jinja2/default.nix  | 38 +++++++++++++++----
 1 file changed, 31 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/django-jinja2/default.nix b/pkgs/development/python-modules/django-jinja2/default.nix
index 0bbaf6e0699d..079a6ab677c1 100644
--- a/pkgs/development/python-modules/django-jinja2/default.nix
+++ b/pkgs/development/python-modules/django-jinja2/default.nix
@@ -3,19 +3,26 @@
   buildPythonPackage,
   pythonOlder,
   fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # dependencies
   django,
   jinja2,
-  python,
+
+  # tests
+  pytest-django,
+  pytestCheckHook
 }:
 
 buildPythonPackage rec {
   pname = "django-jinja";
   version = "2.11.0";
+  pyproject = true;
 
   disabled = pythonOlder "3.8";
 
-  format = "setuptools";
-
   src = fetchFromGitHub {
     owner = "niwinz";
     repo = "django-jinja";
@@ -23,17 +30,34 @@ buildPythonPackage rec {
     hash = "sha256-0gkv9xinHux8TRiNBLl/JgcimXU3CzysxzGR2jn7OZ4=";
   };
 
+  build-system = [ setuptools ];
+
   propagatedBuildInputs = [
     django
     jinja2
   ];
 
-  checkPhase = ''
-    runHook preCheck
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-django
+  ];
 
-    ${python.interpreter} testing/runtests.py
+  preCheck = ''
+    pushd testing
+    export DJANGO_SETTINGS_MODULE=settings
+  '';
+
+  pytestFlagsArray = [
+    "testapp/tests.py"
+  ];
+
+  disabledTests = lib.optionals (lib.versionAtLeast django.version "5.2") [
+    # https://github.com/niwinz/django-jinja/issues/317
+    "test_autoscape_with_form_errors"
+  ];
 
-    runHook postCheck
+  postCheck = ''
+    popd
   '';
 
   meta = {
