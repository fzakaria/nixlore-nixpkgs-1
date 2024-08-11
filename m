From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.reorder-python-imports: 3.12.0 -> 3.13.0
Date: Sun, 11 Aug 2024 14:27:19 +0000
Message-ID: <333926.patch.09324af5cfdc@nixpkgs.nixlore.dev>
In-Reply-To: <333926@nixpkgs.nixlore.dev>
References: <333926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333926/commits/09324af5cfdc8a34f60c446c9835a3cae52191b0
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: asottile/reorder-python-imports@refs/tags/v3.12.0...v3.13.0
---
 .../reorder-python-imports/default.nix        | 22 +++++++++----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/reorder-python-imports/default.nix b/pkgs/development/python-modules/reorder-python-imports/default.nix
index f907993c888c..06201690ea5e 100644
--- a/pkgs/development/python-modules/reorder-python-imports/default.nix
+++ b/pkgs/development/python-modules/reorder-python-imports/default.nix
@@ -1,30 +1,30 @@
 {
   lib,
   buildPythonPackage,
+  classify-imports,
   fetchFromGitHub,
   pytestCheckHook,
   pythonOlder,
-  aspy-refactor-imports,
-  classify-imports,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "reorder-python-imports";
-  version = "3.12.0";
-  format = "setuptools";
+  version = "3.13.0";
+  pyproject = true;
+
   disabled = pythonOlder "3.8";
 
   src = fetchFromGitHub {
     owner = "asottile";
     repo = "reorder_python_imports";
-    rev = "v${version}";
-    hash = "sha256-bKv9APbraR2359IzzkzXs4sEXrTvGK3J4LO3wFHOti0=";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-N0hWrrUeojlUDZx2Azs/y2kCaknQ62hHdp0J2ZXPElY=";
   };
 
-  propagatedBuildInputs = [
-    aspy-refactor-imports
-    classify-imports
-  ];
+  build-system = [ setuptools ];
+
+  dependencies = [ classify-imports ];
 
   pythonImportsCheck = [ "reorder_python_imports" ];
 
@@ -36,9 +36,9 @@ buildPythonPackage rec {
 
   meta = with lib; {
     description = "Tool for automatically reordering python imports";
-    mainProgram = "reorder-python-imports";
     homepage = "https://github.com/asottile/reorder_python_imports";
     license = licenses.mit;
     maintainers = with maintainers; [ gador ];
+    mainProgram = "reorder-python-imports";
   };
 }
