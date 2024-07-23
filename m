From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pytest-flake8: 1.2.0 -> 1.2.2 and mark broken
Date: Tue, 23 Jul 2024 09:22:35 +0000
Message-ID: <329366.patch.b23dd56df3b2@nixpkgs.nixlore.dev>
In-Reply-To: <329366@nixpkgs.nixlore.dev>
References: <329366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329366/commits/b23dd56df3b27f92d28ea1b5f7635de4415c59d6
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/coherent-oss/pytest-flake8/compare/refs/tags/v1.2.0...v1.2.2

Changelog: https://github.com/coherent-oss/pytest-flake8/blob/refs/tags/v1.2.2/NEWS.rst
---
 .../python-modules/pytest-flake8/default.nix  | 20 ++++---------------
 1 file changed, 4 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-flake8/default.nix b/pkgs/development/python-modules/pytest-flake8/default.nix
index be1cc3523ccc..f45abf0941fa 100644
--- a/pkgs/development/python-modules/pytest-flake8/default.nix
+++ b/pkgs/development/python-modules/pytest-flake8/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "pytest-flake8";
-  version = "1.2.0";
+  version = "1.2.2";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     owner = "coherent-oss";
     repo = "pytest-flake8";
     rev = "refs/tags/v${version}";
-    hash = "sha256-VNefGRB++FZFIGOS8Pyxbfe0zAXqwy+p6uERE70+CT4=";
+    hash = "sha256-FsJysBj5S5HHGay+YZKMgb9RdUN637J+FfNl+m9l6ik=";
   };
 
   build-system = [ setuptools-scm ];
@@ -28,21 +28,9 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [ pytestCheckHook ];
 
-  disabledTests = [
-    # https://github.com/coherent-oss/pytest-flake8/issues/2
-    "test_version"
-    "test_default_flake8_ignores"
-    "test_ignores_all"
-    "test_w293w292"
-    "test_mtime_caching"
-    "test_ok_verbose"
-    "test_keyword_match"
-    "test_run_on_init_file"
-    "test_unicode_error"
-    "test_junit_classname"
-  ];
-
   meta = {
+    # https://github.com/coherent-oss/pytest-flake8/issues/3
+    broken = lib.versionAtLeast flake8.version "6";
     changelog = "https://github.com/coherent-oss/pytest-flake8/blob/${src.rev}/NEWS.rst";
     description = "py.test plugin for efficiently checking PEP8 compliance";
     homepage = "https://github.com/coherent-oss/pytest-flake8";
