From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.detectron2: fix on darwin, cleanup
Date: Sun, 09 Mar 2025 22:24:13 +0000
Message-ID: <388545.patch.acc53adc916c@nixpkgs.nixlore.dev>
In-Reply-To: <388545@nixpkgs.nixlore.dev>
References: <388545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388545/commits/acc53adc916cbb07292eb66ac8d2bf4b996e0c6c
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/detectron2/default.nix     | 133 ++++++++++--------
 1 file changed, 77 insertions(+), 56 deletions(-)

diff --git a/pkgs/development/python-modules/detectron2/default.nix b/pkgs/development/python-modules/detectron2/default.nix
index 3f017850dfec..67b5414ca40f 100644
--- a/pkgs/development/python-modules/detectron2/default.nix
+++ b/pkgs/development/python-modules/detectron2/default.nix
@@ -3,72 +3,70 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+
+  # nativeBuildInputs
   ninja,
   which,
-  # build inputs
-  pillow,
-  matplotlib,
-  pycocotools,
-  termcolor,
-  yacs,
-  tabulate,
+
+  # buildInputs
+  pybind11,
+
+  # dependencies
+  black,
   cloudpickle,
-  tqdm,
-  tensorboard,
   fvcore,
+  hydra-core,
   iopath,
+  matplotlib,
   omegaconf,
-  hydra-core,
   packaging,
-  torch,
+  pillow,
+  pycocotools,
   pydot,
-  black,
-  # optional dependencies
+  tabulate,
+  tensorboard,
+  termcolor,
+  torch,
+  tqdm,
+  yacs,
+
+  # optional-dependencies
   fairscale,
-  timm,
+  psutil,
+  pygments,
   scipy,
   shapely,
-  pygments,
-  psutil,
-  # check inputs
-  pytestCheckHook,
-  torchvision,
+  timm,
+
+  # tests
   av,
   opencv4,
   pytest-mock,
-  pybind11,
+  pytestCheckHook,
+  torchvision,
 }:
 
 let
   pname = "detectron2";
   version = "0.6";
-  optional-dependencies = {
-    all = [
-      fairscale
-      timm
-      scipy
-      shapely
-      pygments
-      psutil
-    ];
-  };
 in
 buildPythonPackage {
   inherit pname version;
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "facebookresearch";
     repo = "detectron2";
     tag = "v${version}";
-    sha256 = "1w6cgvc8r2lwr72yxicls650jr46nriv1csivp2va9k1km8jx2sf";
+    hash = "sha256-TosuUZ1hJrXF3VGzsGO2hmQJitGUxe7FyZyKjNh+zPA=";
   };
 
-  postPatch = ''
+  postPatch =
     # https://github.com/facebookresearch/detectron2/issues/5010
-    substituteInPlace detectron2/data/transforms/transform.py \
-      --replace "interp=Image.LINEAR" "interp=Image.BILINEAR"
-  '';
+    ''
+      substituteInPlace detectron2/data/transforms/transform.py \
+        --replace-fail "interp=Image.LINEAR" "interp=Image.BILINEAR"
+    '';
 
   nativeBuildInputs = [
     ninja
@@ -77,29 +75,45 @@ buildPythonPackage {
 
   buildInputs = [ pybind11 ];
 
-  pythonRelaxDeps = [ "black" ];
+  pythonRelaxDeps = [
+    "black"
+    "iopath"
+  ];
 
-  propagatedBuildInputs = [
-    pillow
-    matplotlib
-    pycocotools
-    termcolor
-    yacs
-    tabulate
+  pythonRemoveDeps = [
+    "future"
+  ];
+
+  dependencies = [
+    black
     cloudpickle
-    tqdm
-    tensorboard
     fvcore
+    hydra-core
     iopath
+    matplotlib
     omegaconf
-    hydra-core
     packaging
-    black
-    torch # not explicitly declared in setup.py because they expect you to install it yourself
+    pillow
+    pycocotools
     pydot # no idea why this is not in their setup.py
+    tabulate
+    tensorboard
+    termcolor
+    torch # not explicitly declared in setup.py because they expect you to install it yourself
+    tqdm
+    yacs
   ];
 
-  optional-dependencies = optional-dependencies;
+  optional-dependencies = {
+    all = [
+      fairscale
+      timm
+      scipy
+      shapely
+      pygments
+      psutil
+    ];
+  };
 
   nativeCheckInputs = [
     av
@@ -109,10 +123,11 @@ buildPythonPackage {
     torchvision
   ];
 
-  preCheck = ''
+  preCheck =
     # prevent import errors for C extension modules
-    rm -r detectron2
-  '';
+    ''
+      rm -r detectron2
+    '';
 
   pytestFlagsArray = [
     # prevent include $sourceRoot/projects/*/tests
@@ -168,14 +183,20 @@ buildPythonPackage {
       "test_build_dataloader_inference"
       "test_build_iterable_dataloader_inference"
       "test_to_iterable"
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      # RuntimeError: required keyword attribute 'value' has the wrong type
+      "test_apply_deltas_tracing"
+      "test_imagelist_padding_tracing"
+      "test_roi_pooler_tracing"
     ];
 
   pythonImportsCheck = [ "detectron2" ];
 
-  meta = with lib; {
+  meta = {
     description = "Facebooks's next-generation platform for object detection, segmentation and other visual recognition tasks";
     homepage = "https://github.com/facebookresearch/detectron2";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ happysalada ];
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ happysalada ];
   };
 }
