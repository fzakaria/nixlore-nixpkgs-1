From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pytest-examples: skip failing tests
Date: Fri, 21 Feb 2025 10:36:59 +0000
Message-ID: <383886.patch.8984ed43d0d0@nixpkgs.nixlore.dev>
In-Reply-To: <383886@nixpkgs.nixlore.dev>
References: <383886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383886/commits/8984ed43d0d0fccf704ce56b230e5de1fe52007b
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pytest-examples/default.nix     | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-examples/default.nix b/pkgs/development/python-modules/pytest-examples/default.nix
index b944b4f6c5a4..bc9e7136e84c 100644
--- a/pkgs/development/python-modules/pytest-examples/default.nix
+++ b/pkgs/development/python-modules/pytest-examples/default.nix
@@ -1,13 +1,12 @@
 {
   lib,
-  black,
   buildPythonPackage,
   fetchFromGitHub,
   hatchling,
   pytest,
-  pytestCheckHook,
-  pythonOlder,
+  black,
   ruff,
+  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
@@ -15,8 +14,6 @@ buildPythonPackage rec {
   version = "0.0.15";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
   src = fetchFromGitHub {
     owner = "pydantic";
     repo = "pytest-examples";
@@ -39,6 +36,13 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "pytest_examples" ];
 
+  disabledTests = [
+    # Fails with AssertionError because formatting is different than expected
+    "test_black_error"
+    "test_black_error_dot_space"
+    "test_black_error_multiline"
+  ];
+
   meta = {
     description = "Pytest plugin for testing examples in docstrings and markdown files";
     homepage = "https://github.com/pydantic/pytest-examples";
