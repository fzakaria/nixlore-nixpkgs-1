From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.poetry-core: 1.9.1 -> 2.0.0
Date: Tue, 07 Jan 2025 15:19:51 +0000
Message-ID: <371828.patch.9b05b87c8adf@nixpkgs.nixlore.dev>
In-Reply-To: <371828@nixpkgs.nixlore.dev>
References: <371828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371828/commits/9b05b87c8adff2826d63eedfe45470e5e795d3d1
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/python-poetry/poetry-core/blob/refs/tags/2.0.0/CHANGELOG.md
---
 .../python-modules/poetry-core/default.nix    | 23 +++++++++++++------
 1 file changed, 16 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/poetry-core/default.nix b/pkgs/development/python-modules/poetry-core/default.nix
index 62dfdcb3918c..8f66d7fe70dc 100644
--- a/pkgs/development/python-modules/poetry-core/default.nix
+++ b/pkgs/development/python-modules/poetry-core/default.nix
@@ -6,55 +6,64 @@
   pythonOlder,
   build,
   git,
+  pytest-cov-stub,
   pytest-mock,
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
 
-  disabled = pythonOlder "3.8";
+  disabled = pythonOlder "3.9";
 
   src = fetchFromGitHub {
     owner = "python-poetry";
     repo = "poetry-core";
     tag = version;
-    hash = "sha256-L8lR9sUdRYqjkDCQ0XHXZm5X6xD40t1gxlGiovvb/+8=";
+    hash = "sha256-3dmvFn2rxtR0SK8oiEHIVJhpJpX4Mm/6kZnIYNSDv90=";
   };
 
   nativeCheckInputs = [
     build
     git
     pytest-mock
+    pytest-cov-stub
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
+    # Distribution timestamp mismatches, as we operate on 1980-01-02
+    "test_sdist_mtime_zero"
+    "test_sdist_members_mtime_default"
+    "test_dist_info_date_time_default_value"
   ];
 
   pythonImportsCheck = [ "poetry.core" ];
 
-  # Allow for package to use pep420's native namespaces
+  # Allow for packages to use PEP420's native namespace
   pythonNamespaces = [ "poetry" ];
 
   env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang "-Wno-int-conversion";
 
   meta = with lib; {
     changelog = "https://github.com/python-poetry/poetry-core/blob/${src.rev}/CHANGELOG.md";
-    description = "Core utilities for Poetry";
+    description = "Poetry PEP 517 Build Backend";
     homepage = "https://github.com/python-poetry/poetry-core/";
     license = licenses.mit;
-    maintainers = [ ];
+    maintainers = teams.python.members;
   };
 }
