From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.python-kasa: 0.7.7 -> 0.8.0
Date: Thu, 05 Dec 2024 23:04:45 +0000
Message-ID: <362236.patch.4ff710fa3afc@nixpkgs.nixlore.dev>
In-Reply-To: <362236@nixpkgs.nixlore.dev>
References: <362236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362236/commits/4ff710fa3afc1ca73bc9b91d94b1b3b3827083fd
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/python-kasa/python-kasa/blob/0.8.0/CHANGELOG.md
---
 .../python-modules/python-kasa/default.nix         | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/python-kasa/default.nix b/pkgs/development/python-modules/python-kasa/default.nix
index 796b3e601f38..04ad6ebceb91 100644
--- a/pkgs/development/python-modules/python-kasa/default.nix
+++ b/pkgs/development/python-modules/python-kasa/default.nix
@@ -10,11 +10,12 @@
   kasa-crypt,
   orjson,
   ptpython,
-  pydantic,
+  mashumaro,
   pytest-asyncio,
   pytest-freezer,
   pytest-mock,
   pytest-socket,
+  pytest-xdist,
   pytestCheckHook,
   pythonOlder,
   rich,
@@ -23,16 +24,16 @@
 
 buildPythonPackage rec {
   pname = "python-kasa";
-  version = "0.7.7";
+  version = "0.8.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.9";
+  disabled = pythonOlder "3.11";
 
   src = fetchFromGitHub {
     owner = "python-kasa";
     repo = "python-kasa";
     rev = "refs/tags/${version}";
-    hash = "sha256-405FrKG1jZNrxTmz/K8vqwPhiOqrxURWVCpyFQRJeXc=";
+    hash = "sha256-z4MBH4fBiR996/0nCsCkRYBD0+bd+NowJLR1ee2hr4Y=";
   };
 
   build-system = [ hatchling ];
@@ -42,7 +43,7 @@ buildPythonPackage rec {
     async-timeout
     asyncclick
     cryptography
-    pydantic
+    mashumaro
   ];
 
   nativeCheckInputs = [
@@ -50,6 +51,7 @@ buildPythonPackage rec {
     pytest-freezer
     pytest-mock
     pytest-socket
+    pytest-xdist
     pytestCheckHook
     voluptuous
   ];
@@ -69,7 +71,7 @@ buildPythonPackage rec {
 
   disabledTestPaths = [
     # Skip the examples tests
-    "kasa/tests/test_readme_examples.py"
+    "tests/test_readme_examples.py"
   ];
 
   pythonImportsCheck = [ "kasa" ];
