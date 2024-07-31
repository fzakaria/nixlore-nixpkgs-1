From: "Dennis Wuitz" <dennish@wuitz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/22] temporary fixes
Date: Wed, 31 Jul 2024 00:43:59 +0000
Message-ID: <331179.patch.7a22485731a0@nixpkgs.nixlore.dev>
In-Reply-To: <331179@nixpkgs.nixlore.dev>
References: <331179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331179/commits/7a22485731a0e0df142c8e5600545fc2a9e31b4c
X-GitHub-Login: DerDennisOP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/deepface/default.nix       | 34 +++++++++----------
 .../python-modules/mtcnn/default.nix          |  4 +--
 .../python-modules/retinaface/default.nix     | 10 +++---
 3 files changed, 21 insertions(+), 27 deletions(-)

diff --git a/pkgs/development/python-modules/deepface/default.nix b/pkgs/development/python-modules/deepface/default.nix
index 9736144f9d37..178517d4675f 100644
--- a/pkgs/development/python-modules/deepface/default.nix
+++ b/pkgs/development/python-modules/deepface/default.nix
@@ -7,7 +7,7 @@
   flask-cors,
   gdown,
   gunicorn,
-  keras,
+  tf-keras,
   mtcnn,
   numpy,
   opencv4,
@@ -56,29 +56,27 @@ buildPythonPackage rec {
       deepface/basemodels/ArcFace.py \
       deepface/basemodels/GhostFaceNet.py \
       deepface/basemodels/OpenFace.py \
-      deepface/basemodels/VGGFace.py
+      deepface/basemodels/VGGFace.py \
+      deepface/modules/preprocessing.py
     do
       substituteInPlace $x \
-        --replace-fail "tensorflow.keras" "tensorflow.python.keras"
+        --replace-fail "tensorflow.keras" "tf_keras.api._v2.keras"
     done
 
-    substituteInPlace deepface/modules/preprocessing.py \
-      --replace-fail "tensorflow." ""
+    # substituteInPlace deepface/basemodels/OpenFace.py \
+    #   --replace-fail ", BatchNormalization" "" \
+    #   --replace-fail "# pylint: disable=unnecessary-lambda" "from keras.layers import BatchNormalization"
 
-    substituteInPlace deepface/basemodels/OpenFace.py \
-      --replace-fail ", BatchNormalization" "" \
-      --replace-fail "# pylint: disable=unnecessary-lambda" "from keras.layers import BatchNormalization"
+    # substituteInPlace deepface/basemodels/ArcFace.py \
+    #   --replace-fail "BatchNormalization," "" \
+    #   --replace-fail "# pylint: disable=too-few-public-methods" "from keras.layers import BatchNormalization"
 
-    substituteInPlace deepface/basemodels/ArcFace.py \
-      --replace-fail "BatchNormalization," "" \
-      --replace-fail "# pylint: disable=too-few-public-methods" "from keras.layers import BatchNormalization"
+    # substituteInPlace deepface/basemodels/GhostFaceNet.py \
+    #   --replace-fail "BatchNormalization," "" \
+    #   --replace-fail "# pylint: disable=line-too-long, too-few-public-methods, no-else-return, unsubscriptable-object, comparison-with-callable" "from keras.layers import BatchNormalization"
 
-    substituteInPlace deepface/basemodels/GhostFaceNet.py \
-      --replace-fail "BatchNormalization," "" \
-      --replace-fail "# pylint: disable=line-too-long, too-few-public-methods, no-else-return, unsubscriptable-object, comparison-with-callable" "from keras.layers import BatchNormalization"
-
-    substituteInPlace deepface/basemodels/Facenet.py \
-      --replace-fail "from tensorflow.python.keras.layers import BatchNormalization" "from keras.layers import BatchNormalization" \
+    # substituteInPlace deepface/basemodels/Facenet.py \
+    #   --replace-fail "from keras.layers import BatchNormalization" "from keras.layers import BatchNormalization" \
 
     # fix path
     substituteInPlace deepface/detectors/OpenCv.py \
@@ -93,7 +91,7 @@ buildPythonPackage rec {
     flask-cors
     gdown
     gunicorn
-    keras
+    tf-keras
     mtcnn
     numpy
     opencv4
diff --git a/pkgs/development/python-modules/mtcnn/default.nix b/pkgs/development/python-modules/mtcnn/default.nix
index 9a69209fcf96..4e2903b351f0 100644
--- a/pkgs/development/python-modules/mtcnn/default.nix
+++ b/pkgs/development/python-modules/mtcnn/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  keras,
   tf-keras,
   opencv4,
   pythonOlder,
@@ -35,13 +34,12 @@ buildPythonPackage {
 
     # https://github.com/tensorflow/tensorflow/issues/15736
     substituteInPlace mtcnn/network/factory.py \
-      --replace-fail "tensorflow." ""
+      --replace-fail "tensorflow.keras" "tf_keras.api._v2.keras"
   '';
 
   build-system = [ setuptools ];
 
   propagatedBuildInputs = [
-    keras
     tf-keras
     opencv4
   ];
diff --git a/pkgs/development/python-modules/retinaface/default.nix b/pkgs/development/python-modules/retinaface/default.nix
index b5949e3677b3..a3549828d796 100644
--- a/pkgs/development/python-modules/retinaface/default.nix
+++ b/pkgs/development/python-modules/retinaface/default.nix
@@ -3,7 +3,6 @@
   buildPythonPackage,
   fetchFromGitHub,
   gdown,
-  keras,
   tf-keras,
   numpy,
   opencv4,
@@ -35,12 +34,12 @@ buildPythonPackage rec {
 
     # https://github.com/tensorflow/tensorflow/issues/15736
     substituteInPlace retinaface/RetinaFace.py \
-      --replace-fail "tensorflow." "tensorflow.python."
+      --replace-fail "tensorflow.keras" "tf_keras.api._v2.keras"
 
     substituteInPlace retinaface/model/retinaface_model.py \
-      --replace-fail "tensorflow." "tensorflow.python." \
-      --replace-fail "BatchNormalization," "" \
-      --replace-fail "# configurations" "from keras.layers import BatchNormalization"
+      --replace-fail "tensorflow.keras" "tf_keras.api._v2.keras" \
+      # --replace-fail "BatchNormalization," "" \
+      # --replace-fail "# configurations" "from keras.layers import BatchNormalization"
   '';
 
   disabledTestPaths = [
@@ -53,7 +52,6 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [
     gdown
-    keras
     tf-keras
     numpy
     opencv4
