From: "Dennis Wuitz" <dennish@wuitz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/22] python3Packages.deepface: init at 0.0.92
Date: Wed, 31 Jul 2024 00:43:42 +0000
Message-ID: <331179.patch.a462817648ff@nixpkgs.nixlore.dev>
In-Reply-To: <331179@nixpkgs.nixlore.dev>
References: <331179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331179/commits/a462817648ff56aeaa43d375d8c40f92ea43f16c
X-GitHub-Login: DerDennisOP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/deepface/default.nix       | 111 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 113 insertions(+)
 create mode 100644 pkgs/development/python-modules/deepface/default.nix

diff --git a/pkgs/development/python-modules/deepface/default.nix b/pkgs/development/python-modules/deepface/default.nix
new file mode 100644
index 000000000000..c93d479e8e5d
--- /dev/null
+++ b/pkgs/development/python-modules/deepface/default.nix
@@ -0,0 +1,111 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  fire,
+  flask,
+  flask-cors,
+  gdown,
+  gunicorn,
+  keras,
+  mtcnn,
+  numpy,
+  opencv4,
+  pandas,
+  pillow,
+  pythonOlder,
+  requests,
+  retinaface,
+  tensorflow,
+  tqdm,
+}:
+
+buildPythonPackage rec {
+  pname = "deepface";
+  version = "0.0.92";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchFromGitHub {
+    owner = "serengil";
+    repo = "deepface";
+    rev = "v${version}";
+    hash = "sha256-Vjm8lfpGyJ7/1CUwIvxXxHqwmv0+iKewYV3vE08gpPQ=";
+  };
+
+  postPatch = ''
+    # prevent collisions
+    substituteInPlace setup.py \
+      --replace-fail "data_files=[(\"\", [\"README.md\", \"requirements.txt\", \"package_info.json\"])]," ""
+
+    # https://github.com/tensorflow/tensorflow/issues/15736
+    for x in \
+      deepface/basemodels/DeepID.py \
+      deepface/extendedmodels/Age.py \
+      deepface/extendedmodels/Race.py \
+      deepface/basemodels/FbDeepFace.py \
+      deepface/basemodels/Facenet.py \
+      deepface/models/FacialRecognition.py \
+      deepface/extendedmodels/Gender.py \
+      deepface/models/Demography.py \
+      deepface/extendedmodels/Emotion.py \
+      deepface/basemodels/ArcFace.py \
+      deepface/basemodels/GhostFaceNet.py \
+      deepface/basemodels/OpenFace.py \
+      deepface/basemodels/VGGFace.py
+    do
+      substituteInPlace $x \
+        --replace-fail "tensorflow.keras" "tensorflow.python.keras"
+    done
+
+    substituteInPlace deepface/modules/preprocessing.py \
+      --replace-fail "tensorflow." ""
+
+    substituteInPlace deepface/basemodels/OpenFace.py \
+      --replace-fail ", BatchNormalization" "" \
+      --replace-fail "# pylint: disable=unnecessary-lambda" "from keras.layers import BatchNormalization"
+
+    substituteInPlace deepface/basemodels/ArcFace.py \
+      --replace-fail "BatchNormalization," "" \
+      --replace-fail "# pylint: disable=too-few-public-methods" "from keras.layers import BatchNormalization"
+
+    substituteInPlace deepface/basemodels/GhostFaceNet.py \
+      --replace-fail "BatchNormalization," "" \
+      --replace-fail "# pylint: disable=line-too-long, too-few-public-methods, no-else-return, unsubscriptable-object, comparison-with-callable" "from keras.layers import BatchNormalization"
+
+    substituteInPlace deepface/basemodels/Facenet.py \
+      --replace-fail "from tensorflow.python.keras.layers import BatchNormalization" "from keras.layers import BatchNormalization" \
+  '';
+
+  propagatedBuildInputs = [
+    fire
+    flask
+    flask-cors
+    gdown
+    gunicorn
+    keras
+    mtcnn
+    numpy
+    opencv4
+    pandas
+    pillow
+    requests
+    retinaface
+    tensorflow
+    tqdm
+  ];
+
+  # requires internet connection
+  doCheck = false;
+
+  pythonImportsCheck = [ "deepface" ];
+
+  meta = with lib; {
+    description = "A Lightweight Face Recognition and Facial Attribute Analysis (Age, Gender, Emotion and Race) Library for Python";
+    homepage = "https://github.com/serengil/deepface";
+    changelog = "https://github.com/serengil/deepface/releases/tag/v${version}";
+    license = licenses.mit;
+    maintainers = with maintainers; [ derdennisop ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9f14f3dbf1fb..e85d8562990f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2963,6 +2963,8 @@ self: super: with self; {
 
   deepdish = callPackage ../development/python-modules/deepdish { };
 
+  deepface = callPackage ../development/python-modules/deepface { };
+
   deepl = callPackage ../development/python-modules/deepl { };
 
   deepmerge = callPackage ../development/python-modules/deepmerge { };
