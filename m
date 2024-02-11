From: "Patka" <patka@patka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.fastembed: fix build
Date: Sun, 11 Feb 2024 18:59:56 +0000
Message-ID: <288119.patch.fffc747c7d4e@nixpkgs.nixlore.dev>
In-Reply-To: <288119@nixpkgs.nixlore.dev>
References: <288119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288119/commits/fffc747c7d4e8f02fa496ef28e7e9f2f69ff5f2d
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/fastembed/default.nix           | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/fastembed/default.nix b/pkgs/development/python-modules/fastembed/default.nix
index 65536d16151b..045e16397caa 100644
--- a/pkgs/development/python-modules/fastembed/default.nix
+++ b/pkgs/development/python-modules/fastembed/default.nix
@@ -1,10 +1,14 @@
 { lib
 , buildPythonPackage
 , fetchFromGitHub
+, huggingface-hub
 , pythonOlder
+, pythonRelaxDepsHook
 , poetry-core
+, onnx
 , onnxruntime
 , requests
+, setuptools
 , tokenizers
 , tqdm
 , pytestCheckHook
@@ -13,7 +17,7 @@
 buildPythonPackage rec {
   pname = "fastembed";
   version = "0.1.2";
-  format = "pyproject";
+  pyproject = true;
 
   disabled = pythonOlder "3.8";
 
@@ -26,9 +30,13 @@ buildPythonPackage rec {
 
   nativeBuildInputs = [
     poetry-core
+    pythonRelaxDepsHook
+    setuptools
   ];
 
   propagatedBuildInputs = [
+    huggingface-hub
+    onnx
     onnxruntime
     requests
     tokenizers
@@ -37,6 +45,10 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "fastembed" ];
 
+  pythonRelaxDeps = [
+    "huggingface-hub"
+  ];
+
   nativeCheckInputs = [
     pytestCheckHook
   ];
