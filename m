From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.email-validator: 2.1.2 -> 2.2.0
Date: Fri, 26 Jul 2024 13:35:11 +0000
Message-ID: <330173.patch.f6e6b5d09ac4@nixpkgs.nixlore.dev>
In-Reply-To: <330173@nixpkgs.nixlore.dev>
References: <330173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330173/commits/f6e6b5d09ac44c9f6b46890b951c90e042585b6c
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog:
https://github.com/JoshData/python-email-validator/releases/tag/v2.2.0

Co-authored-by: Pol Dellaiera <pol.dellaiera@protonmail.com>
---
 .../email-validator/default.nix               | 38 ++++++++++++-------
 1 file changed, 24 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/email-validator/default.nix b/pkgs/development/python-modules/email-validator/default.nix
index 735496b67645..dfa59d85ef34 100644
--- a/pkgs/development/python-modules/email-validator/default.nix
+++ b/pkgs/development/python-modules/email-validator/default.nix
@@ -1,31 +1,43 @@
 {
   lib,
   buildPythonPackage,
+  pythonOlder,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # dependencies
   dnspython,
-  fetchPypi,
   idna,
+
+  # checks
   pytestCheckHook,
-  pythonOlder,
 }:
 
 buildPythonPackage rec {
   pname = "email-validator";
-  version = "2.1.2";
-  format = "setuptools";
+  version = "2.2.0";
+  pyproject = true;
 
   disabled = pythonOlder "3.8";
 
-  src = fetchPypi {
-    pname = "email_validator";
-    inherit version;
-    hash = "sha256-FMDz00PEvto3QAQhs5+kEbvjOnXfIIJd9zrVPgap8Ew=";
+  src = fetchFromGitHub {
+    owner = "JoshData";
+    repo = "python-email-validator";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-G6aiRLKR50XExLHo5bCPV2m70G71w4pFvgC6+j8NNGI=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     dnspython
     idna
   ];
 
+  pythonImportsCheck = [ "email_validator" ];
+
   nativeCheckInputs = [ pytestCheckHook ];
 
   disabledTestPaths = [
@@ -34,14 +46,12 @@ buildPythonPackage rec {
     "tests/test_main.py"
   ];
 
-  pythonImportsCheck = [ "email_validator" ];
-
-  meta = with lib; {
+  meta = {
     description = "Email syntax and deliverability validation library";
     mainProgram = "email_validator";
     homepage = "https://github.com/JoshData/python-email-validator";
     changelog = "https://github.com/JoshData/python-email-validator/releases/tag/v${version}";
-    license = licenses.cc0;
-    maintainers = with maintainers; [ siddharthist ];
+    license = lib.licenses.cc0;
+    maintainers = with lib.maintainers; [ siddharthist ];
   };
 }
