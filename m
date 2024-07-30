From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.optimum: fix by relaxing dependency
Date: Tue, 30 Jul 2024 13:16:47 +0000
Message-ID: <331084.patch.22238b5e38ee@nixpkgs.nixlore.dev>
In-Reply-To: <331084@nixpkgs.nixlore.dev>
References: <331084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331084/commits/22238b5e38eef4f076a73de2aab7ba8b7ea2c383
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/optimum/default.nix        | 28 ++++++++++++-------
 1 file changed, 18 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/optimum/default.nix b/pkgs/development/python-modules/optimum/default.nix
index 279db6eded5f..c7d204d10eec 100644
--- a/pkgs/development/python-modules/optimum/default.nix
+++ b/pkgs/development/python-modules/optimum/default.nix
@@ -3,24 +3,30 @@
   buildPythonPackage,
   fetchFromGitHub,
   pythonOlder,
+
+  # build-system
+  setuptools,
+
+  # dependencies
   coloredlogs,
   datasets,
+  huggingface-hub,
+  numpy,
+  packaging,
+  sympy,
+  torch,
+  transformers,
+
+  # optional-dependencies
   diffusers,
   evaluate,
   h5py,
-  huggingface-hub,
-  numpy,
   onnx,
   onnxruntime,
-  packaging,
   protobuf,
-  setuptools,
-  sympy,
   tensorflow,
   tf2onnx,
   timm,
-  torch,
-  transformers,
 }:
 
 buildPythonPackage rec {
@@ -39,6 +45,8 @@ buildPythonPackage rec {
 
   build-system = [ setuptools ];
 
+  pythonRelaxDeps = [ "transformers" ];
+
   dependencies = [
     coloredlogs
     datasets
@@ -108,12 +116,12 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "optimum" ];
 
-  meta = with lib; {
+  meta = {
     description = "Accelerate training and inference of 🤗 Transformers and 🤗 Diffusers with easy to use hardware optimization tools";
     mainProgram = "optimum-cli";
     homepage = "https://github.com/huggingface/optimum";
     changelog = "https://github.com/huggingface/optimum/releases/tag/${src.rev}";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ natsukium ];
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ natsukium ];
   };
 }
