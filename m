From: "PerchunPak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.griffe: 1.6.0 -> 1.7.3
Date: Sun, 18 May 2025 20:56:51 +0000
Message-ID: <408495.patch.2f2075167206@nixpkgs.nixlore.dev>
In-Reply-To: <408495@nixpkgs.nixlore.dev>
References: <408495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408495/commits/2f2075167206ecf9f4eb02068b51b4f46ca078ea
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d923e62ef138717e57b0ead1c3316201d2575498)
---
 .../python-modules/griffe/default.nix         | 24 +++++++++----------
 1 file changed, 11 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/griffe/default.nix b/pkgs/development/python-modules/griffe/default.nix
index ce2028fc7e4a..5d8a72e80448 100644
--- a/pkgs/development/python-modules/griffe/default.nix
+++ b/pkgs/development/python-modules/griffe/default.nix
@@ -6,32 +6,25 @@
   fetchFromGitHub,
   git,
   jsonschema,
-  mkdocstrings,
   pdm-backend,
   pytestCheckHook,
-  pythonOlder,
 }:
 
 buildPythonPackage rec {
   pname = "griffe";
-  version = "1.6.0";
+  version = "1.7.3";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
   src = fetchFromGitHub {
     owner = "mkdocstrings";
     repo = "griffe";
     tag = version;
-    hash = "sha256-Cs3qJlF1k1cKmbH7bXkn8+XDRC0sZqVdrMPIw0dSWD8=";
+    hash = "sha256-H5bkS8NK96M2W+kH1KijmzVL5Y04KY9xc5Vw5l1lfws=";
   };
 
   build-system = [ pdm-backend ];
 
-  dependencies = [
-    colorama
-    mkdocstrings
-  ];
+  dependencies = [ colorama ];
 
   nativeCheckInputs = [
     git
@@ -45,12 +38,17 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "griffe" ];
 
-  meta = with lib; {
+  disabledTestPaths = [
+    # Circular dependencies
+    "tests/test_api.py"
+  ];
+
+  meta = {
     description = "Signatures for entire Python programs";
     homepage = "https://github.com/mkdocstrings/griffe";
     changelog = "https://github.com/mkdocstrings/griffe/blob/${src.tag}/CHANGELOG.md";
-    license = licenses.isc;
-    maintainers = with maintainers; [ fab ];
+    license = lib.licenses.isc;
+    maintainers = with lib.maintainers; [ fab ];
     mainProgram = "griffe";
   };
 }
