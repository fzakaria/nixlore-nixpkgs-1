From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.insightface: clean up dependencies
Date: Sun, 20 Oct 2024 04:44:17 +0000
Message-ID: <349922.patch.536bceb64b46@nixpkgs.nixlore.dev>
In-Reply-To: <349922@nixpkgs.nixlore.dev>
References: <349922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349922/commits/536bceb64b46f1e2fed23986ef108504b1412da5
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/insightface/default.nix    | 20 ++++++++++++-------
 1 file changed, 13 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/insightface/default.nix b/pkgs/development/python-modules/insightface/default.nix
index 1199e09eae0d..4b4787d0a418 100644
--- a/pkgs/development/python-modules/insightface/default.nix
+++ b/pkgs/development/python-modules/insightface/default.nix
@@ -7,16 +7,18 @@
   fetchPypi,
   insightface,
   matplotlib,
-  mxnet,
   numpy,
   onnx,
   onnxruntime,
   opencv4,
+  pillow,
   prettytable,
   pythonOlder,
+  requests,
+  setuptools,
+  scipy,
   scikit-image,
   scikit-learn,
-  tensorboard,
   testers,
   tqdm,
   stdenv,
@@ -34,22 +36,26 @@ buildPythonPackage rec {
     hash = "sha256-8ZH3GWEuuzcBj0GTaBRQBUTND4bm/NZ2wCPzVMZo3fc=";
   };
 
-  build-system = [ cython ];
+  build-system = [
+    cython
+    setuptools
+  ];
 
   dependencies = [
+    albumentations
     easydict
     matplotlib
-    mxnet
     numpy
     onnx
     onnxruntime
     opencv4
+    pillow
+    prettytable
+    requests
     scikit-learn
     scikit-image
-    tensorboard
+    scipy
     tqdm
-    albumentations
-    prettytable
   ];
 
   pythonImportsCheck = [
