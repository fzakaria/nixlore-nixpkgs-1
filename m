From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 047/100] python312Packages.django-autocomplete-light: 3.9.4 -> 3.11.0
Date: Wed, 15 Jan 2025 21:17:31 +0000
Message-ID: <374142.patch.9558f7c2e482@nixpkgs.nixlore.dev>
In-Reply-To: <374142@nixpkgs.nixlore.dev>
References: <374142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374142/commits/9558f7c2e482c90567b5ec161f02e250a34643a4
X-GitHub-Login: HarisDotParis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/yourlabs/django-autocomplete-light/compare/refs/tags/3.9.4...3.11.0

Changelog: https://github.com/yourlabs/django-autocomplete-light/blob/3.11.0/CHANGELOG
---
 .../django-autocomplete-light/default.nix     | 68 ++++++-------------
 1 file changed, 21 insertions(+), 47 deletions(-)

diff --git a/pkgs/development/python-modules/django-autocomplete-light/default.nix b/pkgs/development/python-modules/django-autocomplete-light/default.nix
index eb83b99d8bef..0faec04d3e78 100644
--- a/pkgs/development/python-modules/django-autocomplete-light/default.nix
+++ b/pkgs/development/python-modules/django-autocomplete-light/default.nix
@@ -1,74 +1,48 @@
 {
   lib,
   buildPythonPackage,
-  fetchFromGitHub,
+  django-taggit,
   django,
-  six,
+  fetchFromGitHub,
   pytestCheckHook,
-  django-debug-toolbar,
-  django-extensions,
-  django-taggit,
-  django-tagging,
-  mock,
-  pytest-django,
-  selenium,
-  splinter,
-  sqlparse,
-  tenacity,
-  whitenoise,
+  pythonOlder,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "django-autocomplete-light";
-  version = "3.9.4";
-  format = "setuptools";
+  version = "3.11.0";
+  pyproject = true;
+
+  disabled = pythonOlder "3.9";
 
   src = fetchFromGitHub {
     owner = "yourlabs";
     repo = "django-autocomplete-light";
-    rev = version;
-    hash = "sha256-YUiGN6q7ARM/rg7d+ykeDEYZDYjB+DHxMCmdme6QccU=";
+    tag = version;
+    hash = "sha256-Lcl14CVmpDoEdEq49sL4GFtWWqFcVoSjOJOBU7oWeH4=";
   };
 
-  propagatedBuildInputs = [
-    django
-    six
-  ];
+  build-system = [ setuptools ];
 
-  # Too many un-packaged dependencies
-  doCheck = false;
-
-  nativeCheckInputs = [
-    pytestCheckHook
-    django-debug-toolbar
-    django-extensions
-    django-taggit
-    django-tagging
-    mock
-    pytest-django
-    selenium
-    splinter
-    sqlparse
-    tenacity
-    whitenoise
+  dependencies = [ django ];
 
-    # FIXME: not packaged
-    # django-generic-m2m
-    # django-gm2m
-    # django-querysetsequence
-    # pytest-splinter
-    # dango-nested-admin
-    # djhacker
-  ];
+  optional-dependencies = {
+    tags = [ django-taggit ];
+    # nested = [ django-nested-admin ];
+    # genericm2m = [ django-generic-m2m ];
+    # gfk = [ django-querysetsequence ];
+  };
 
-  # Taken from tox.ini
-  preCheck = "cd test_project";
+  # Too many un-packaged dependencies
+  doCheck = false;
 
   pythonImportsCheck = [ "dal" ];
 
   meta = with lib; {
     description = "Fresh approach to autocomplete implementations, specially for Django";
     homepage = "https://django-autocomplete-light.readthedocs.io";
+    changelog = "https://github.com/yourlabs/django-autocomplete-light/blob/${version}/CHANGELOG";
     license = licenses.bsd3;
     maintainers = with maintainers; [ ambroisie ];
   };
