From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python313Packages.django-bootstrap5: 24.3 -> 25.1
Date: Mon, 03 Mar 2025 02:12:37 +0000
Message-ID: <386557.patch.83c878262e35@nixpkgs.nixlore.dev>
In-Reply-To: <386557@nixpkgs.nixlore.dev>
References: <386557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386557/commits/83c878262e35eb0773d36ca2c02163a8115afd72
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/zostera/django-bootstrap5/blob/v25.1/CHANGELOG.md
---
 .../python-modules/django-bootstrap5/default.nix   | 14 +++++---------
 1 file changed, 5 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/django-bootstrap5/default.nix b/pkgs/development/python-modules/django-bootstrap5/default.nix
index 5f92f912b217..7b7f2bba0620 100644
--- a/pkgs/development/python-modules/django-bootstrap5/default.nix
+++ b/pkgs/development/python-modules/django-bootstrap5/default.nix
@@ -4,18 +4,17 @@
   buildPythonPackage,
   django,
   fetchFromGitHub,
+  hatchling,
   jinja2,
   pillow,
   pytest-django,
   pytestCheckHook,
   pythonOlder,
-  setuptools-scm,
-  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "django-bootstrap5";
-  version = "24.3";
+  version = "25.1";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -24,13 +23,10 @@ buildPythonPackage rec {
     owner = "zostera";
     repo = "django-bootstrap5";
     rev = "v${version}";
-    hash = "sha256-8e0Pi4uSvQhiLYiMgOqWJWDc/KPMXxyU5pnT9jvFZLU=";
+    hash = "sha256-5VYw9Kq33/YFW9mFzkFzhrxavfx6r/CtC1SJhZbanhg=";
   };
 
-  build-system = [
-    setuptools
-    setuptools-scm
-  ];
+  build-system = [ hatchling ];
 
   dependencies = [ django ];
 
@@ -44,7 +40,7 @@ buildPythonPackage rec {
     pillow
     pytest-django
     pytestCheckHook
-  ] ++ lib.flatten (builtins.attrValues optional-dependencies);
+  ] ++ lib.flatten (lib.attrValues optional-dependencies);
 
   preCheck = ''
     export DJANGO_SETTINGS_MODULE=tests.app.settings
