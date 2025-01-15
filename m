From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 043/100] python312Packages.django-bootstrap5: 24.1 -> 24.3
Date: Wed, 15 Jan 2025 21:17:27 +0000
Message-ID: <374142.patch.c22c6a55e057@nixpkgs.nixlore.dev>
In-Reply-To: <374142@nixpkgs.nixlore.dev>
References: <374142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374142/commits/c22c6a55e057ed45d1f2dca21efc6d6f9779097b
X-GitHub-Login: HarisDotParis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/zostera/django-bootstrap5/compare/v24.1...v24.3

Changelog: https://github.com/zostera/django-bootstrap5/blob/v24.3/CHANGELOG.md
---
 .../django-bootstrap5/default.nix             | 29 ++++++++++---------
 1 file changed, 15 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/django-bootstrap5/default.nix b/pkgs/development/python-modules/django-bootstrap5/default.nix
index b35c586efa36..5f92f912b217 100644
--- a/pkgs/development/python-modules/django-bootstrap5/default.nix
+++ b/pkgs/development/python-modules/django-bootstrap5/default.nix
@@ -1,26 +1,21 @@
 {
   lib,
+  beautifulsoup4,
   buildPythonPackage,
-  fetchFromGitHub,
-  pythonOlder,
-
-  # build-system
-  setuptools,
-  setuptools-scm,
-
-  # dependencies
   django,
-
-  # tests
-  beautifulsoup4,
+  fetchFromGitHub,
+  jinja2,
   pillow,
   pytest-django,
   pytestCheckHook,
+  pythonOlder,
+  setuptools-scm,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "django-bootstrap5";
-  version = "24.1";
+  version = "24.3";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -29,7 +24,7 @@ buildPythonPackage rec {
     owner = "zostera";
     repo = "django-bootstrap5";
     rev = "v${version}";
-    hash = "sha256-JbmwEPkj34tsK3tUtb56FPjU0emwERVXEc4fzlepdXY=";
+    hash = "sha256-8e0Pi4uSvQhiLYiMgOqWJWDc/KPMXxyU5pnT9jvFZLU=";
   };
 
   build-system = [
@@ -37,13 +32,19 @@ buildPythonPackage rec {
     setuptools-scm
   ];
 
+  dependencies = [ django ];
+
+  optional-dependencies = {
+    jinja = [ jinja2 ];
+  };
+
   nativeCheckInputs = [
     beautifulsoup4
     (django.override { withGdal = true; })
     pillow
     pytest-django
     pytestCheckHook
-  ];
+  ] ++ lib.flatten (builtins.attrValues optional-dependencies);
 
   preCheck = ''
     export DJANGO_SETTINGS_MODULE=tests.app.settings
