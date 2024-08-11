From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.pytest-django: run all tests
Date: Sun, 11 Aug 2024 15:34:36 +0000
Message-ID: <333933.patch.6b046b466cd7@nixpkgs.nixlore.dev>
In-Reply-To: <333933@nixpkgs.nixlore.dev>
References: <333933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333933/commits/6b046b466cd7e644500b9a645e91c839262f7dbc
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously some would be skipped with messages like

    SKIPPED [1] tests/test_db_setup.py:203: could not import 'xdist': No module named 'xdist'
---
 .../development/python-modules/pytest-django/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-django/default.nix b/pkgs/development/python-modules/pytest-django/default.nix
index d1fe3b75ca1c..71e6e66c5b5b 100644
--- a/pkgs/development/python-modules/pytest-django/default.nix
+++ b/pkgs/development/python-modules/pytest-django/default.nix
@@ -7,6 +7,7 @@
   setuptools-scm,
   django-configurations,
   pytest,
+  pytest-xdist,
   pytestCheckHook,
 }:
 buildPythonPackage rec {
@@ -19,17 +20,18 @@ buildPythonPackage rec {
     hash = "sha256-XQVP4BHFbzsQ+Xj0Go77Llrfx+aA7zb7VxraHyR3nZA=";
   };
 
-  nativeBuildInputs = [
+  build-system = [
     setuptools
     setuptools-scm
   ];
 
   buildInputs = [ pytest ];
 
-  propagatedBuildInputs = [ django ];
+  dependencies = [ django ];
 
   nativeCheckInputs = [
     django-configurations
+    pytest-xdist
     pytestCheckHook
   ];
 
@@ -49,7 +51,8 @@ buildPythonPackage rec {
   __darwinAllowLocalNetworking = true;
 
   meta = with lib; {
-    description = "py.test plugin for testing of Django applications";
+    changelog = "https://github.com/pytest-dev/pytest-django/blob/v${version}/docs/changelog.rst";
+    description = "Pytest plugin for testing of Django applications";
     homepage = "https://pytest-django.readthedocs.org/en/latest/";
     license = licenses.bsd3;
   };
