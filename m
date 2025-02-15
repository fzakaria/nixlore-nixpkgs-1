From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.strawberry-django: 0.55.2 -> 0.56.0
Date: Sat, 15 Feb 2025 13:39:22 +0000
Message-ID: <382312.patch.01f8f3168568@nixpkgs.nixlore.dev>
In-Reply-To: <382312@nixpkgs.nixlore.dev>
References: <382312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382312/commits/01f8f3168568900ea30f0bbadb56a174456fc4c3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/strawberry-graphql/strawberry-django/compare/refs/tags/v0.55.2...v0.56.0

Changelog: https://github.com/strawberry-graphql/strawberry-django/blob/v0.56.0/CHANGELOG.md
---
 .../strawberry-django/default.nix             | 40 ++++++++++---------
 1 file changed, 21 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/python-modules/strawberry-django/default.nix b/pkgs/development/python-modules/strawberry-django/default.nix
index 41462711f736..1c44e7018f77 100644
--- a/pkgs/development/python-modules/strawberry-django/default.nix
+++ b/pkgs/development/python-modules/strawberry-django/default.nix
@@ -10,7 +10,6 @@
   # dependencies
   asgiref,
   django,
-  django-tree-queries,
   strawberry-graphql,
 
   # optional-dependencies
@@ -22,6 +21,7 @@
   django-guardian,
   django-mptt,
   django-polymorphic,
+  django-tree-queries,
   factory-boy,
   pillow,
   psycopg2,
@@ -33,14 +33,14 @@
 
 buildPythonPackage rec {
   pname = "strawberry-django";
-  version = "0.55.2";
+  version = "0.56.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "strawberry-graphql";
     repo = "strawberry-django";
     tag = "v${version}";
-    hash = "sha256-ZoZryOHTD7o8btoyQrk3SAAkw8CgIOwmybijbf5/SrQ=";
+    hash = "sha256-X0pbvC0+RCc2HLt/StN6AE7+kEv/9bywvLzuL3FKOhU=";
   };
 
   build-system = [
@@ -49,9 +49,8 @@ buildPythonPackage rec {
   ];
 
   dependencies = [
-    asgiref
     django
-    django-tree-queries
+    asgiref
     strawberry-graphql
   ];
 
@@ -60,21 +59,24 @@ buildPythonPackage rec {
     enum = [ django-choices-field ];
   };
 
+  nativeCheckInputs =
+    [
+      pytestCheckHook
 
-  nativeCheckInputs = [
-    pytestCheckHook
-
-    django-guardian
-    django-mptt
-    django-polymorphic
-    factory-boy
-    pillow
-    psycopg2
-    pytest-cov-stub
-    pytest-django
-    pytest-mock
-    pytest-snapshot
-  ] ++ optional-dependencies.debug-toolbar ++ optional-dependencies.enum;
+      django-guardian
+      django-mptt
+      django-polymorphic
+      django-tree-queries
+      factory-boy
+      pillow
+      psycopg2
+      pytest-cov-stub
+      pytest-django
+      pytest-mock
+      pytest-snapshot
+    ]
+    ++ optional-dependencies.debug-toolbar
+    ++ optional-dependencies.enum;
 
   pythonImportsCheck = [ "strawberry_django" ];
 
