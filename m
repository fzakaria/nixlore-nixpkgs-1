From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python311Packages.tensorflow-datasets: 4.9.4 -> 4.9.7
Date: Thu, 30 May 2024 09:33:01 +0000
Message-ID: <315845.patch.d19210a20c5e@nixpkgs.nixlore.dev>
In-Reply-To: <315845@nixpkgs.nixlore.dev>
References: <315845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315845/commits/d19210a20c5e9f899ff9c6b242cec1f903965978
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/tensorflow/datasets/releases/tag/v4.9.7

Diff: https://github.com/tensorflow/datasets/compare/v4.9.4...v4.9.7
---
 .../tensorflow-datasets/corruptions.patch     | 22 ------
 .../tensorflow-datasets/default.nix           | 70 +++++++++----------
 2 files changed, 34 insertions(+), 58 deletions(-)
 delete mode 100644 pkgs/development/python-modules/tensorflow-datasets/corruptions.patch

diff --git a/pkgs/development/python-modules/tensorflow-datasets/corruptions.patch b/pkgs/development/python-modules/tensorflow-datasets/corruptions.patch
deleted file mode 100644
index 71e5da5e11bb..000000000000
--- a/pkgs/development/python-modules/tensorflow-datasets/corruptions.patch
+++ /dev/null
@@ -1,22 +0,0 @@
-diff --git a/tensorflow_datasets/image_classification/corruptions.py b/tensorflow_datasets/image_classification/corruptions.py
-index 066c4460..cb9a6667 100644
---- a/tensorflow_datasets/image_classification/corruptions.py
-+++ b/tensorflow_datasets/image_classification/corruptions.py
-@@ -35,7 +35,7 @@ FROST_FILENAMES = []
- 
- 
- def _imagemagick_bin():
--  return 'imagemagick'  # pylint: disable=unreachable
-+  return 'convert'  # pylint: disable=unreachable
- 
- 
- # /////////////// Corruption Helpers ///////////////
-@@ -675,7 +675,7 @@ def spatter(x, severity=1):
-     #     ker = np.array([[-1,-2,-3],[-2,0,0],[-3,0,1]], dtype=np.float32)
-     #     ker -= np.mean(ker)
-     ker = np.array([[-2, -1, 0], [-1, 1, 1], [0, 1, 2]])
--    dist = cv2.filter2D(dist, cv2.CVX_8U, ker)
-+    dist = cv2.filter2D(dist, cv2.CV_8U, ker)
-     dist = cv2.blur(dist, (3, 3)).astype(np.float32)
- 
-     m = cv2.cvtColor(liquid_layer * dist, cv2.COLOR_GRAY2BGRA)
diff --git a/pkgs/development/python-modules/tensorflow-datasets/default.nix b/pkgs/development/python-modules/tensorflow-datasets/default.nix
index 15a8115c2036..73922819ad7c 100644
--- a/pkgs/development/python-modules/tensorflow-datasets/default.nix
+++ b/pkgs/development/python-modules/tensorflow-datasets/default.nix
@@ -1,81 +1,82 @@
 {
-  apache-beam,
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # dependencies
   array-record,
-  attrs,
+  dill,
+  dm-tree,
+  future,
+  immutabledict,
+  importlib-resources,
+  numpy,
+  promise,
+  protobuf,
+  psutil,
+  requests,
+  simple-parsing,
+  six,
+  tensorflow-metadata,
+  termcolor,
+  tqdm,
+
+  # tests
+  apache-beam,
   beautifulsoup4,
-  buildPythonPackage,
   click,
   datasets,
-  dill,
-  dm-tree,
-  fetchFromGitHub,
   ffmpeg,
-  future,
   imagemagick,
-  importlib-resources,
   jax,
   jaxlib,
   jinja2,
   langdetect,
-  lib,
   lxml,
   matplotlib,
   mwparserfromhell,
   mwxml,
   networkx,
   nltk,
-  numpy,
   opencv4,
   pandas,
   pillow,
-  promise,
-  protobuf,
-  psutil,
   pycocotools,
   pydub,
   pytest-xdist,
   pytestCheckHook,
-  requests,
   scikit-image,
   scipy,
-  six,
   tensorflow,
-  tensorflow-metadata,
-  termcolor,
   tifffile,
-  tqdm,
   zarr,
 }:
 
 buildPythonPackage rec {
   pname = "tensorflow-datasets";
-  version = "4.9.4";
-  format = "setuptools";
+  version = "4.9.7";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tensorflow";
     repo = "datasets";
     rev = "refs/tags/v${version}";
-    hash = "sha256-HY/atBEWeEJgBNxEapq9jPFoZbFof2AHEDAiJa/lYAE=";
+    hash = "sha256-pnut5z3rEYIOOhsQT6uVjPdy+SqftKptSQMwxbMXoKA=";
   };
 
-  patches = [
-    # addresses https://github.com/tensorflow/datasets/issues/3673
-    ./corruptions.patch
-  ];
-
-  propagatedBuildInputs = [
+  dependencies = [
     array-record
-    attrs
     dill
     dm-tree
     future
+    immutabledict
     importlib-resources
     numpy
     promise
     protobuf
     psutil
     requests
+    simple-parsing
     six
     tensorflow-metadata
     termcolor
@@ -85,7 +86,7 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "tensorflow_datasets" ];
 
   nativeCheckInputs = [
-    apache-beam
+    # apache-beam
     beautifulsoup4
     click
     datasets
@@ -147,10 +148,6 @@ buildPythonPackage rec {
     "tensorflow_datasets/core/features/audio_feature_test.py"
     "tensorflow_datasets/image/lsun_test.py"
 
-    # Requires `envlogger` which is not packaged in `nixpkgs`.
-    "tensorflow_datasets/rlds/locomotion/locomotion_test.py"
-    "tensorflow_datasets/rlds/robosuite_panda_pick_place_can/robosuite_panda_pick_place_can_test.py"
-
     # Fails with `TypeError: Constant constructor takes either 0 or 2 positional arguments`
     # deep in TF AutoGraph. Doesn't reproduce in Docker with Ubuntu 22.04 => might be related
     # to the differences in some of the dependencies?
@@ -171,10 +168,11 @@ buildPythonPackage rec {
     "tensorflow_datasets/text/c4_utils_test.py"
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Library of datasets ready to use with TensorFlow";
     homepage = "https://www.tensorflow.org/datasets/overview";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ ndl ];
+    changelog = "https://github.com/tensorflow/datasets/releases/tag/v${version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ ndl ];
   };
 }
