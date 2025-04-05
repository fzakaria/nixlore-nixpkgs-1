From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.karton-classifier: 2.0.0 -> 2.1.0
Date: Sat, 05 Apr 2025 12:18:49 +0000
Message-ID: <396314.patch.7bae0dcfd06e@nixpkgs.nixlore.dev>
In-Reply-To: <396314@nixpkgs.nixlore.dev>
References: <396314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396314/commits/7bae0dcfd06e6873ab8a3fb27fc278b27382d4d6
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/CERT-Polska/karton-classifier/compare/refs/tags/v2.0.0...v2.1.0

Changelog: https://github.com/CERT-Polska/karton-classifier/releases/tag/v2.1.0
---
 .../python-modules/karton-classifier/default.nix  | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/karton-classifier/default.nix b/pkgs/development/python-modules/karton-classifier/default.nix
index 49e42ff66cfc..c37533c8561d 100644
--- a/pkgs/development/python-modules/karton-classifier/default.nix
+++ b/pkgs/development/python-modules/karton-classifier/default.nix
@@ -7,12 +7,13 @@
   karton-core,
   pytestCheckHook,
   python-magic,
+  yara-python,
   pythonOlder,
 }:
 
 buildPythonPackage rec {
   pname = "karton-classifier";
-  version = "2.0.0";
+  version = "2.1.0";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -21,7 +22,7 @@ buildPythonPackage rec {
     owner = "CERT-Polska";
     repo = "karton-classifier";
     tag = "v${version}";
-    hash = "sha256-DH8I4Lbbs2TVMvYlvh/P2I/7O4+VechP2JDDVHNsTSg=";
+    hash = "sha256-YqxRiQ/kJheEJpYDqRNu9FydfnNX3OlGjgfX9Hwv+dM=";
   };
 
   pythonRelaxDeps = [
@@ -35,6 +36,7 @@ buildPythonPackage rec {
     chardet
     karton-core
     python-magic
+    yara-python
   ];
 
   nativeCheckInputs = [ pytestCheckHook ];
@@ -43,17 +45,18 @@ buildPythonPackage rec {
 
   disabledTests = [
     # Tests expecting results from a different version of libmagic
-    "test_process_archive_ace"
-    "test_process_runnable_win32_lnk"
+    "test_process_archive"
     "test_process_misc_csv"
+    "test_process_runnable_win32_jar"
+    "test_process_runnable_win32_lnk"
   ];
 
   meta = with lib; {
     description = "File type classifier for the Karton framework";
-    mainProgram = "karton-classifier";
     homepage = "https://github.com/CERT-Polska/karton-classifier";
     changelog = "https://github.com/CERT-Polska/karton-classifier/releases/tag/v${version}";
-    license = with licenses; [ bsd3 ];
+    license = licenses.bsd3;
     maintainers = with maintainers; [ fab ];
+    mainProgram = "karton-classifier";
   };
 }
