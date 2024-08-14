From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.ignite: refactor
Date: Wed, 14 Aug 2024 02:59:16 +0000
Message-ID: <334523.patch.775776cd9b0e@nixpkgs.nixlore.dev>
In-Reply-To: <334523@nixpkgs.nixlore.dev>
References: <334523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334523/commits/775776cd9b0ee2eb326d7d3ddf182a5718e5b141
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ignite/default.nix         | 42 ++++++++++++-------
 1 file changed, 28 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/ignite/default.nix b/pkgs/development/python-modules/ignite/default.nix
index d1bac885264f..efa9a412a05d 100644
--- a/pkgs/development/python-modules/ignite/default.nix
+++ b/pkgs/development/python-modules/ignite/default.nix
@@ -2,22 +2,23 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  pythonOlder,
+  setuptools,
   pytestCheckHook,
   pytest-xdist,
   torchvision,
-  pythonOlder,
   matplotlib,
   mock,
   packaging,
   torch,
-  scikit-learn,
-  tqdm,
 }:
 
 buildPythonPackage rec {
   pname = "ignite";
   version = "0.5.1";
-  format = "setuptools";
+  pyproject = true;
+
+  disabled = pythonOlder "3.8";
 
   src = fetchFromGitHub {
     owner = "pytorch";
@@ -26,6 +27,13 @@ buildPythonPackage rec {
     hash = "sha256-J0xrqAGwH0bAs59T7zA8irMWOGbE2+Zd9kwqxYUYYMA=";
   };
 
+  build-system = [ setuptools ];
+
+  dependencies = [
+    packaging
+    torch
+  ];
+
   nativeCheckInputs = [
     pytestCheckHook
     matplotlib
@@ -33,12 +41,6 @@ buildPythonPackage rec {
     pytest-xdist
     torchvision
   ];
-  propagatedBuildInputs = [
-    packaging
-    torch
-    scikit-learn
-    tqdm
-  ];
 
   # runs successfully in 3.9, however, async isn't correctly closed so it will fail after test suite.
   doCheck = pythonOlder "3.9";
@@ -76,10 +78,22 @@ buildPythonPackage rec {
     "visdom"
   ];
 
-  meta = with lib; {
+  pythonImportsCheck = [
+    "ignite"
+    "ignite.engine"
+    "ignite.handlers"
+    "ignite.metrics"
+    "ignite.distributed"
+    "ignite.exceptions"
+    "ignite.utils"
+    "ignite.contrib"
+  ];
+
+  meta = {
     description = "High-level training library for PyTorch";
-    homepage = "https://pytorch.org/ignite";
-    license = licenses.bsd3;
-    maintainers = [ maintainers.bcdarwin ];
+    homepage = "https://pytorch-ignite.ai";
+    changelog = "https://github.com/pytorch/ignite/releases/tag/v${version}";
+    license = lib.licenses.bsd3;
+    maintainers = [ lib.maintainers.bcdarwin ];
   };
 }
