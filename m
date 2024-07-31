From: "Dennis Wuitz" <dennish@wuitz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/22] temporary fixes
Date: Wed, 31 Jul 2024 00:43:57 +0000
Message-ID: <331179.patch.c275ba558664@nixpkgs.nixlore.dev>
In-Reply-To: <331179@nixpkgs.nixlore.dev>
References: <331179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331179/commits/c275ba558664475142d28f0d2c9adaa344a14496
X-GitHub-Login: DerDennisOP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/deepface/default.nix       | 24 +++++++++----------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/deepface/default.nix b/pkgs/development/python-modules/deepface/default.nix
index 9736144f9d37..20382cb20840 100644
--- a/pkgs/development/python-modules/deepface/default.nix
+++ b/pkgs/development/python-modules/deepface/default.nix
@@ -59,26 +59,26 @@ buildPythonPackage rec {
       deepface/basemodels/VGGFace.py
     do
       substituteInPlace $x \
-        --replace-fail "tensorflow.keras" "tensorflow.python.keras"
+        --replace-fail "tensorflow.keras" "keras.api"
     done
 
     substituteInPlace deepface/modules/preprocessing.py \
       --replace-fail "tensorflow." ""
 
-    substituteInPlace deepface/basemodels/OpenFace.py \
-      --replace-fail ", BatchNormalization" "" \
-      --replace-fail "# pylint: disable=unnecessary-lambda" "from keras.layers import BatchNormalization"
+    # substituteInPlace deepface/basemodels/OpenFace.py \
+    #   --replace-fail ", BatchNormalization" "" \
+    #   --replace-fail "# pylint: disable=unnecessary-lambda" "from keras.layers import BatchNormalization"
 
-    substituteInPlace deepface/basemodels/ArcFace.py \
-      --replace-fail "BatchNormalization," "" \
-      --replace-fail "# pylint: disable=too-few-public-methods" "from keras.layers import BatchNormalization"
+    # substituteInPlace deepface/basemodels/ArcFace.py \
+    #   --replace-fail "BatchNormalization," "" \
+    #   --replace-fail "# pylint: disable=too-few-public-methods" "from keras.layers import BatchNormalization"
 
-    substituteInPlace deepface/basemodels/GhostFaceNet.py \
-      --replace-fail "BatchNormalization," "" \
-      --replace-fail "# pylint: disable=line-too-long, too-few-public-methods, no-else-return, unsubscriptable-object, comparison-with-callable" "from keras.layers import BatchNormalization"
+    # substituteInPlace deepface/basemodels/GhostFaceNet.py \
+    #   --replace-fail "BatchNormalization," "" \
+    #   --replace-fail "# pylint: disable=line-too-long, too-few-public-methods, no-else-return, unsubscriptable-object, comparison-with-callable" "from keras.layers import BatchNormalization"
 
-    substituteInPlace deepface/basemodels/Facenet.py \
-      --replace-fail "from tensorflow.python.keras.layers import BatchNormalization" "from keras.layers import BatchNormalization" \
+    # substituteInPlace deepface/basemodels/Facenet.py \
+    #   --replace-fail "from keras.layers import BatchNormalization" "from keras.layers import BatchNormalization" \
 
     # fix path
     substituteInPlace deepface/detectors/OpenCv.py \
