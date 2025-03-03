From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python312Packages.pynndescent: modernize
Date: Mon, 03 Mar 2025 07:15:13 +0000
Message-ID: <386620.patch.5e93f9d111d7@nixpkgs.nixlore.dev>
In-Reply-To: <386620@nixpkgs.nixlore.dev>
References: <386620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386620/commits/5e93f9d111d74f14e67ba4dd6f410b2e7bee0774
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pynndescent/default.nix    | 35 +++++++++++--------
 1 file changed, 20 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/pynndescent/default.nix b/pkgs/development/python-modules/pynndescent/default.nix
index 00a3e513ea67..d0a1efa0addb 100644
--- a/pkgs/development/python-modules/pynndescent/default.nix
+++ b/pkgs/development/python-modules/pynndescent/default.nix
@@ -1,16 +1,20 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
-  importlib-metadata,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # dependencies
   joblib,
   llvmlite,
   numba,
   scikit-learn,
   scipy,
-  setuptools,
+
+  # tests
   pytestCheckHook,
-  pythonOlder,
 }:
 
 buildPythonPackage rec {
@@ -18,31 +22,32 @@ buildPythonPackage rec {
   version = "0.5.13";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-10JUwO4KHu7IRZfV/on+3Pd4WT7qvjLC+XQSk0qYAPs=";
+  src = fetchFromGitHub {
+    owner = "lmcinnes";
+    repo = "pynndescent";
+    tag = "release-${version}";
+    hash = "sha256-oE/oy5doHduESHlRPuPHruiw1yUZmuUTe6PrgQlT6O8=";
   };
 
-  nativeBuildInputs = [ setuptools ];
+  build-system = [ setuptools ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     joblib
     llvmlite
     numba
     scikit-learn
     scipy
-  ] ++ lib.optionals (pythonOlder "3.8") [ importlib-metadata ];
+  ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
   pythonImportsCheck = [ "pynndescent" ];
 
-  meta = with lib; {
+  meta = {
     description = "Nearest Neighbor Descent";
     homepage = "https://github.com/lmcinnes/pynndescent";
-    license = licenses.bsd2;
-    maintainers = with maintainers; [ mic92 ];
+    changelog = "https://github.com/lmcinnes/pynndescent/releases/tag/release-${version}";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ mic92 ];
   };
 }
