From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.levenshtein: 0.26.0 -> 0.27.0
Date: Tue, 14 Jan 2025 08:27:07 +0000
Message-ID: <373668.patch.c0954a8d2f38@nixpkgs.nixlore.dev>
In-Reply-To: <373668@nixpkgs.nixlore.dev>
References: <373668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373668/commits/c0954a8d2f38776b5766ffba1eadd40e876d86a4
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff:
https://github.com/maxbachmann/Levenshtein/compare/refs/tags/v0.26.0...v0.27.0

Changelog:
https://github.com/maxbachmann/Levenshtein/blob/refs/tags/v0.27.0/HISTORY.md
---
 .../python-modules/levenshtein/default.nix    | 23 ++++++++-----------
 1 file changed, 10 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/levenshtein/default.nix b/pkgs/development/python-modules/levenshtein/default.nix
index 367c6f0eb1ec..9e8ea3dec57c 100644
--- a/pkgs/development/python-modules/levenshtein/default.nix
+++ b/pkgs/development/python-modules/levenshtein/default.nix
@@ -1,29 +1,26 @@
 {
   lib,
   buildPythonPackage,
+  fetchFromGitHub,
   cmake,
   cython,
-  fetchFromGitHub,
   ninja,
-  pytestCheckHook,
-  pythonOlder,
-  rapidfuzz,
-  rapidfuzz-cpp,
   scikit-build-core,
+  rapidfuzz-cpp,
+  rapidfuzz,
+  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "levenshtein";
-  version = "0.26.0";
+  version = "0.27.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.9";
-
   src = fetchFromGitHub {
     owner = "maxbachmann";
     repo = "Levenshtein";
     tag = "v${version}";
-    hash = "sha256-uLOOAmJ8Y0z+tuIIOSnI8qZoZ+IA2+tNBX1lDCvc8+A=";
+    hash = "sha256-kiYu46qv8sBBcPoCo3PN1q9F0EJ1s5hAMKavPaztM4s=";
     fetchSubmodules = true; # # for vendored `rapidfuzz-cpp`
   };
 
@@ -44,11 +41,11 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "Levenshtein" ];
 
-  meta = with lib; {
+  meta = {
     description = "Functions for fast computation of Levenshtein distance and string similarity";
     homepage = "https://github.com/maxbachmann/Levenshtein";
-    changelog = "https://github.com/maxbachmann/Levenshtein/blob/${src.rev}/HISTORY.md";
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ fab ];
+    changelog = "https://github.com/maxbachmann/Levenshtein/blob/v${version}/HISTORY.md";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ fab ];
   };
 }
