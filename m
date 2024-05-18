From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python311Packages.django-import-export: format with nixfmt
Date: Sat, 18 May 2024 12:58:38 +0000
Message-ID: <312650.patch.12ba07f728f6@nixpkgs.nixlore.dev>
In-Reply-To: <312650@nixpkgs.nixlore.dev>
References: <312650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312650/commits/12ba07f728f610cdd680ee3e45d965b85f9be06d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../django-import-export/default.nix          | 71 +++++++------------
 1 file changed, 25 insertions(+), 46 deletions(-)

diff --git a/pkgs/development/python-modules/django-import-export/default.nix b/pkgs/development/python-modules/django-import-export/default.nix
index fd6f0d43f7ea..a57a770444ed 100644
--- a/pkgs/development/python-modules/django-import-export/default.nix
+++ b/pkgs/development/python-modules/django-import-export/default.nix
@@ -1,16 +1,17 @@
-{ lib
-, buildPythonPackage
-, chardet
-, diff-match-patch
-, django
-, fetchFromGitHub
-, psycopg2
-, python
-, pythonOlder
-, pythonRelaxDepsHook
-, pytz
-, setuptools-scm
-, tablib
+{
+  lib,
+  buildPythonPackage,
+  chardet,
+  diff-match-patch,
+  django,
+  fetchFromGitHub,
+  psycopg2,
+  python,
+  pythonOlder,
+  pythonRelaxDepsHook,
+  pytz,
+  setuptools-scm,
+  tablib,
 }:
 
 buildPythonPackage rec {
@@ -27,17 +28,11 @@ buildPythonPackage rec {
     hash = "sha256-ItJx9yJSy88/OvkpjGDWGBOMk5YlSquicSWi0tbKeWE=";
   };
 
-  pythonRelaxDeps = [
-    "tablib"
-  ];
+  pythonRelaxDeps = [ "tablib" ];
 
-  build-system = [
-    setuptools-scm
-  ];
+  build-system = [ setuptools-scm ];
 
-  nativeBuildInputs = [
-    pythonRelaxDepsHook
-  ];
+  nativeBuildInputs = [ pythonRelaxDepsHook ];
 
   dependencies = [
     diff-match-patch
@@ -46,27 +41,13 @@ buildPythonPackage rec {
   ];
 
   passthru.optional-dependencies = {
-    all = [
-      tablib
-    ] ++ tablib.optional-dependencies.all;
-    cli = [
-      tablib
-    ] ++ tablib.optional-dependencies.cli;
-    ods = [
-      tablib
-    ] ++ tablib.optional-dependencies.ods;
-    pandas = [
-      tablib
-    ] ++ tablib.optional-dependencies.pandas;
-    xls = [
-      tablib
-    ] ++ tablib.optional-dependencies.xls;
-    xlsx = [
-      tablib
-    ] ++ tablib.optional-dependencies.xlsx;
-    yaml = [
-      tablib
-    ] ++ tablib.optional-dependencies.yaml;
+    all = [ tablib ] ++ tablib.optional-dependencies.all;
+    cli = [ tablib ] ++ tablib.optional-dependencies.cli;
+    ods = [ tablib ] ++ tablib.optional-dependencies.ods;
+    pandas = [ tablib ] ++ tablib.optional-dependencies.pandas;
+    xls = [ tablib ] ++ tablib.optional-dependencies.xls;
+    xlsx = [ tablib ] ++ tablib.optional-dependencies.xlsx;
+    yaml = [ tablib ] ++ tablib.optional-dependencies.yaml;
   };
 
   nativeCheckInputs = [
@@ -81,9 +62,7 @@ buildPythonPackage rec {
     runHook postCheck
   '';
 
-  pythonImportsCheck = [
-    "import_export"
-  ];
+  pythonImportsCheck = [ "import_export" ];
 
   meta = with lib; {
     description = "Django application and library for importing and exporting data with admin integration";
