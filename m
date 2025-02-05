From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/96] python313Packages.python-tado: 0.18.5 -> 0.18.6
Date: Wed, 05 Feb 2025 19:51:15 +0000
Message-ID: <379685.patch.9135874d8925@nixpkgs.nixlore.dev>
In-Reply-To: <379685@nixpkgs.nixlore.dev>
References: <379685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379685/commits/9135874d89252a58faaf54e0e4c186d1e7add0bb
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/wmalgadey/PyTado/releases/tag/0.18.6
---
 .../python-modules/python-tado/default.nix    | 25 ++++++++++++++++---
 1 file changed, 22 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/python-tado/default.nix b/pkgs/development/python-modules/python-tado/default.nix
index 21c2a0046978..4f5e6b14ad6d 100644
--- a/pkgs/development/python-modules/python-tado/default.nix
+++ b/pkgs/development/python-modules/python-tado/default.nix
@@ -2,15 +2,18 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  pytest-cov-stub,
+  pytest-mock,
   pytestCheckHook,
   pythonOlder,
   requests,
+  responses,
   setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "python-tado";
-  version = "0.18.5";
+  version = "0.18.6";
   pyproject = true;
 
   disabled = pythonOlder "3.5";
@@ -19,14 +22,30 @@ buildPythonPackage rec {
     owner = "wmalgadey";
     repo = "PyTado";
     tag = version;
-    hash = "sha256-NW3Au4meVf9QFVqmsx6f2TQus6QxanILx5U5GlVc3TE=";
+    hash = "sha256-pDT159TY1PEG3TLoIaNy5VVpIklclgOvFy4W5HKy7uM=";
   };
 
   build-system = [ setuptools ];
 
   dependencies = [ requests ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [
+    pytest-cov-stub
+    pytest-mock
+    pytestCheckHook
+    responses
+  ];
+
+  disabledTests = [
+    # network access
+    "test_interface_with_tado_api"
+  ];
+
+  disabledTestPaths = [
+    # network access
+    "tests/test_my_tado.py"
+    "tests/test_my_zone.py"
+  ];
 
   pythonImportsCheck = [ "PyTado" ];
 
