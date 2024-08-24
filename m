From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.open-clip-torch: 2.24.0 -> 2.26.1
Date: Sat, 24 Aug 2024 22:19:51 +0000
Message-ID: <337105.patch.fc7ee62b3233@nixpkgs.nixlore.dev>
In-Reply-To: <337105@nixpkgs.nixlore.dev>
References: <337105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337105/commits/fc7ee62b32334529125e770e97353c4277da2377
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mlfoundations/open_clip/compare/refs/tags/v2.24.0...v2.26.1
---
 .../open-clip-torch/default.nix               | 46 +++++++++++--------
 1 file changed, 28 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/python-modules/open-clip-torch/default.nix b/pkgs/development/python-modules/open-clip-torch/default.nix
index 7efac863326c..dc3bf4d78591 100644
--- a/pkgs/development/python-modules/open-clip-torch/default.nix
+++ b/pkgs/development/python-modules/open-clip-torch/default.nix
@@ -1,43 +1,46 @@
 {
   lib,
-  stdenv,
   buildPythonPackage,
-  braceexpand,
+  fetchFromGitHub,
+
+  # build-system
+  pdm-backend,
+
+  # dependencies
   ftfy,
   huggingface-hub,
-  pandas,
   protobuf,
-  pytestCheckHook,
   regex,
   sentencepiece,
   timm,
   torch,
   torchvision,
   tqdm,
+
+  # checks
+  pytestCheckHook,
+  braceexpand,
+  pandas,
   transformers,
-  setuptools,
   webdataset,
-  wheel,
-  fetchFromGitHub,
+
+  stdenv,
 }:
 buildPythonPackage rec {
   pname = "open-clip-torch";
-  version = "2.24.0";
+  version = "2.26.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mlfoundations";
     repo = "open_clip";
     rev = "refs/tags/v${version}";
-    hash = "sha256-ugbXnXiOY9FrNvr8ZxnAgZO/SLCVoXbRgupi8cUwflU=";
+    hash = "sha256-XjPOsGet8VNzwEwzz14f1nF3XOgpkb4OERIc6VrDDZ8=";
   };
 
-  nativeBuildInputs = [
-    setuptools
-    wheel
-  ];
+  build-system = [ pdm-backend ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     ftfy
     huggingface-hub
     protobuf
@@ -59,7 +62,11 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "open_clip" ];
 
-  disabledTestPaths = lib.optionals (stdenv.isAarch64 || stdenv.isDarwin) [ "tests/test_wds.py" ];
+  # -> On Darwin:
+  # AttributeError: Can't pickle local object 'build_params.<locals>.<lambda>'
+  # -> On Linux:
+  # KeyError: Caught KeyError in DataLoader worker process 0
+  disabledTestPaths = [ "tests/test_wds.py" ];
 
   disabledTests =
     [
@@ -79,11 +86,14 @@ buildPythonPackage rec {
       "test_training_clip_with_jit"
     ];
 
-  meta = with lib; {
+  meta = {
     description = "Open source implementation of CLIP";
     homepage = "https://github.com/mlfoundations/open_clip";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ iynaix ];
+    changelog = "https://github.com/mlfoundations/open_clip/releases/tag/v${version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ iynaix ];
     mainProgram = "open-clip";
+    # Segfaults during pythonImportsCheck phase
+    broken = stdenv.hostPlatform.system == "x86_64-darwin";
   };
 }
