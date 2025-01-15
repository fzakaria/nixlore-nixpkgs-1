From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.django-annoying: 0.10.6 -> 0.10.7
Date: Wed, 15 Jan 2025 08:45:52 +0000
Message-ID: <373984.patch.6f25957f8bdc@nixpkgs.nixlore.dev>
In-Reply-To: <373984@nixpkgs.nixlore.dev>
References: <373984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373984/commits/6f25957f8bdceae337d344d511cdd2461eb3e108
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/skorokithakis/django-annoying/compare/refs/tags/v0.10.6...v0.10.7

Changelog: https://github.com/skorokithakis/django-annoying/releases/tag/v$version
---
 .../django-annoying/default.nix               | 21 +++++++------------
 1 file changed, 8 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/django-annoying/default.nix b/pkgs/development/python-modules/django-annoying/default.nix
index bfe0d6f944ba..f244112f0d1b 100644
--- a/pkgs/development/python-modules/django-annoying/default.nix
+++ b/pkgs/development/python-modules/django-annoying/default.nix
@@ -2,34 +2,28 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch,
   django,
   six,
   pytest-django,
+  setuptools,
   pytestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "django-annoying";
-  version = "0.10.6";
-  format = "setuptools";
+  version = "0.10.7";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "skorokithakis";
     repo = "django-annoying";
-    rev = "v${version}";
-    hash = "sha256-M1zOLr1Vjf2U0xlW66Mpno+S+b4IKLklN+kYxRaj6cA=";
+    tag = "v${version}";
+    hash = "sha256-lEl9k2DOJUiCxiSp1xWIGsKbZ9iJlNWr3mxTXlKXbt4=";
   };
 
-  patches = [
-    (fetchpatch {
-      name = "django-4-compatibility.patch";
-      url = "https://github.com/skorokithakis/django-annoying/pull/101/commits/51b5bd7bc8bb7a410400667e00d0813603df32bd.patch";
-      hash = "sha256-gLRlAtIHHJ85I88af3C3y+ZT+nXrj2KrV7QgOuEqspk=";
-    })
-  ];
+  build-system = [ setuptools ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     django
     six
   ];
@@ -44,6 +38,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Django application that tries to eliminate annoying things in the Django framework";
     homepage = "https://skorokithakis.github.io/django-annoying/";
+    changelog = "https://github.com/skorokithakis/django-annoying/releases/tag/v$version";
     license = licenses.bsd3;
     maintainers = with maintainers; [ ambroisie ];
   };
