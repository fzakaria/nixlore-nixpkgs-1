From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.poetry-core: 1.9.1 -> 2.0.0
Date: Thu, 09 Jan 2025 12:09:47 +0000
Message-ID: <372350.patch.fe58a12b9fe7@nixpkgs.nixlore.dev>
In-Reply-To: <372350@nixpkgs.nixlore.dev>
References: <372350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372350/commits/fe58a12b9fe73e05e3a9e46108fcbfc45f9c1022
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/python-poetry/poetry-core/compare/refs/tags/1.9.1...2.0.0

Changelog: https://github.com/python-poetry/poetry-core/blob/refs/tags/2.0.0/CHANGELOG.md
---
 pkgs/by-name/po/poetry/package.nix                | 13 -------------
 .../python-modules/poetry-core/default.nix        | 15 +++++++++++----
 2 files changed, 11 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/po/poetry/package.nix b/pkgs/by-name/po/poetry/package.nix
index 730fdbbc7140..d00b9c5c85c8 100644
--- a/pkgs/by-name/po/poetry/package.nix
+++ b/pkgs/by-name/po/poetry/package.nix
@@ -25,19 +25,6 @@ let
           hash = "sha256-3dmvFn2rxtR0SK8oiEHIVJhpJpX4Mm/6kZnIYNSDv90=";
         };
         patches = [ ];
-        nativeCheckInputs =
-          old.nativeCheckInputs
-          ++ (with self; [
-            trove-classifiers
-          ]);
-        disabledTests = old.disabledTests ++ [
-          # relies on git
-          "test_package_with_include"
-          # Nix changes timestamp
-          "test_dist_info_date_time_default_value"
-          "test_sdist_members_mtime_default"
-          "test_sdist_mtime_zero"
-        ];
       });
     }
     // (plugins self);
diff --git a/pkgs/development/python-modules/poetry-core/default.nix b/pkgs/development/python-modules/poetry-core/default.nix
index 62dfdcb3918c..7a9ad080483a 100644
--- a/pkgs/development/python-modules/poetry-core/default.nix
+++ b/pkgs/development/python-modules/poetry-core/default.nix
@@ -10,12 +10,13 @@
   pytestCheckHook,
   setuptools,
   tomli-w,
+  trove-classifiers,
   virtualenv,
 }:
 
 buildPythonPackage rec {
   pname = "poetry-core";
-  version = "1.9.1";
+  version = "2.0.0";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -24,7 +25,7 @@ buildPythonPackage rec {
     owner = "python-poetry";
     repo = "poetry-core";
     tag = version;
-    hash = "sha256-L8lR9sUdRYqjkDCQ0XHXZm5X6xD40t1gxlGiovvb/+8=";
+    hash = "sha256-3dmvFn2rxtR0SK8oiEHIVJhpJpX4Mm/6kZnIYNSDv90=";
   };
 
   nativeCheckInputs = [
@@ -34,13 +35,19 @@ buildPythonPackage rec {
     pytestCheckHook
     setuptools
     tomli-w
+    trove-classifiers
     virtualenv
   ];
 
-  # Requires git history to work correctly
   disabledTests = [
+    # Requires git history to work correctly
     "default_with_excluded_data"
     "default_src_with_excluded_data"
+    "test_package_with_include"
+    # Nix changes timestamp
+    "test_dist_info_date_time_default_value"
+    "test_sdist_members_mtime_default"
+    "test_sdist_mtime_zero"
   ];
 
   pythonImportsCheck = [ "poetry.core" ];
@@ -55,6 +62,6 @@ buildPythonPackage rec {
     description = "Core utilities for Poetry";
     homepage = "https://github.com/python-poetry/poetry-core/";
     license = licenses.mit;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ dotlambda ];
   };
 }
