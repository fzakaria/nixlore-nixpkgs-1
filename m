From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pynvml: 11.5.0 -> 11.5.3
Date: Sat, 05 Oct 2024 11:48:37 +0000
Message-ID: <346649.patch.3387f0e308d3@nixpkgs.nixlore.dev>
In-Reply-To: <346649@nixpkgs.nixlore.dev>
References: <346649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346649/commits/3387f0e308d3a061222e22eb0b728487f18d6c39
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/gpuopenanalytics/pynvml/compare/refs/tags/11.5.0...11.5.3
---
 pkgs/development/python-modules/pynvml/default.nix | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/pynvml/default.nix b/pkgs/development/python-modules/pynvml/default.nix
index 936a4f5ce847..d7a554205e43 100644
--- a/pkgs/development/python-modules/pynvml/default.nix
+++ b/pkgs/development/python-modules/pynvml/default.nix
@@ -4,7 +4,6 @@
   cudaPackages,
   fetchFromGitHub,
   substituteAll,
-  pythonOlder,
   addDriverRunpath,
   setuptools,
   pytestCheckHook,
@@ -14,15 +13,14 @@
 
 buildPythonPackage rec {
   pname = "pynvml";
-  version = "11.5.0";
+  version = "11.5.3";
   pyproject = true;
-  disabled = pythonOlder "3.6";
 
   src = fetchFromGitHub {
     owner = "gpuopenanalytics";
     repo = "pynvml";
     rev = "refs/tags/${version}";
-    hash = "sha256-K3ZENjgi+TVDxr55dRK1y8SwzfgVIzcnD4oEI+KHRa4=";
+    hash = "sha256-8NkYBRpcW3dvxVc6z17TMRPqA0YK/J/CdjuqgdcTdy8=";
   };
 
   patches = [
@@ -37,7 +35,7 @@ buildPythonPackage rec {
     rm versioneer.py
   '';
 
-  nativeBuildInputs = [
+  build-system = [
     setuptools
     versioneer
   ];
@@ -59,10 +57,10 @@ buildPythonPackage rec {
     print(f"{pynvml.nvmlInit()=}")
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Python bindings for the NVIDIA Management Library";
     homepage = "https://github.com/gpuopenanalytics/pynvml";
-    license = licenses.bsd3;
-    maintainers = [ maintainers.bcdarwin ];
+    license = lib.licenses.bsd3;
+    maintainers = [ lib.maintainers.bcdarwin ];
   };
 }
