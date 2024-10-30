From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pytest-django: 4.8.0 -> 4.9.0, drop pytest-xdist due causing instability
Date: Wed, 30 Oct 2024 00:21:50 +0000
Message-ID: <352235.patch.b4368e5a4d3a@nixpkgs.nixlore.dev>
In-Reply-To: <352235@nixpkgs.nixlore.dev>
References: <352235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352235/commits/b4368e5a4d3a04c39bd3c0f8176752b8d76e80fb
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/pytest-dev/pytest-django/blob/main/docs/changelog.rst#v490-2024-09-02
---
 .../python-modules/pytest-django/default.nix   | 18 +++++++-----------
 1 file changed, 7 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-django/default.nix b/pkgs/development/python-modules/pytest-django/default.nix
index 71e6e66c5b5b..ecd1f702d8a4 100644
--- a/pkgs/development/python-modules/pytest-django/default.nix
+++ b/pkgs/development/python-modules/pytest-django/default.nix
@@ -7,17 +7,17 @@
   setuptools-scm,
   django-configurations,
   pytest,
-  pytest-xdist,
   pytestCheckHook,
 }:
 buildPythonPackage rec {
   pname = "pytest-django";
-  version = "4.8.0";
+  version = "4.9.0";
   pyproject = true;
 
   src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-XQVP4BHFbzsQ+Xj0Go77Llrfx+aA7zb7VxraHyR3nZA=";
+    pname = "pytest_django";
+    inherit version;
+    hash = "sha256-i/e8NYya5vb8UbbOuxkP4gISGW5oBxIfEb1qOwNCgxQ=";
   };
 
   build-system = [
@@ -31,23 +31,18 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     django-configurations
-    pytest-xdist
+    # pytest-xidst causes random errors in the form of: django.db.utils.OperationalError: no such table: app_item
     pytestCheckHook
   ];
 
   preCheck = ''
     # bring pytest_django_test module into PYTHONPATH
-    export PYTHONPATH="$(pwd):$PYTHONPATH"
+    export PYTHONPATH="$PWD:$PYTHONPATH"
 
     # test the lightweight sqlite flavor
     export DJANGO_SETTINGS_MODULE="pytest_django_test.settings_sqlite"
   '';
 
-  disabledTests = [
-    # AttributeError: type object 'TestLiveServer' has no attribute '_test_settings_before_run'
-    "test_settings_restored"
-  ];
-
   __darwinAllowLocalNetworking = true;
 
   meta = with lib; {
@@ -55,5 +50,6 @@ buildPythonPackage rec {
     description = "Pytest plugin for testing of Django applications";
     homepage = "https://pytest-django.readthedocs.org/en/latest/";
     license = licenses.bsd3;
+    maintainers = [ ];
   };
 }
