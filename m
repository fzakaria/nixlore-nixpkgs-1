From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.threat9-test-bed: add standard-telnetlib
Date: Thu, 09 Jan 2025 12:22:50 +0000
Message-ID: <372353.patch.31f1c99ceafd@nixpkgs.nixlore.dev>
In-Reply-To: <372353@nixpkgs.nixlore.dev>
References: <372353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372353/commits/31f1c99ceafd4898698d0b06cab33217ba88086f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/threat9-test-bed/default.nix    | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/threat9-test-bed/default.nix b/pkgs/development/python-modules/threat9-test-bed/default.nix
index 8f4cc23d3e8e..e98cdd6fdd2f 100644
--- a/pkgs/development/python-modules/threat9-test-bed/default.nix
+++ b/pkgs/development/python-modules/threat9-test-bed/default.nix
@@ -8,15 +8,17 @@
   gunicorn,
   pyopenssl,
   pytestCheckHook,
+  pythonAtLeast,
   pythonOlder,
-  setuptools-scm,
   requests,
+  setuptools-scm,
+  standard-telnetlib,
 }:
 
 buildPythonPackage rec {
   pname = "threat9-test-bed";
   version = "0.6.0";
-  format = "setuptools";
+  pyproject = true;
 
   disabled = pythonOlder "3.7";
 
@@ -27,16 +29,16 @@ buildPythonPackage rec {
     hash = "sha256-0YSjMf2gDdrvkDaT77iwfCkiDDXKHnZyI8d7JmBSuCg=";
   };
 
-  nativeBuildInputs = [ setuptools-scm ];
+  build-system = [ setuptools-scm ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     click
     faker
     flask
     gunicorn
     pyopenssl
     requests
-  ];
+  ] ++ lib.optionals (pythonAtLeast "3.13") [ standard-telnetlib ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
@@ -51,9 +53,9 @@ buildPythonPackage rec {
 
   meta = with lib; {
     description = "Module for adding unittests.mock as view functions";
-    mainProgram = "test-bed";
     homepage = "https://github.com/threat9/threat9-test-bed";
     license = licenses.bsd3;
     maintainers = with maintainers; [ fab ];
+    mainProgram = "test-bed";
   };
 }
