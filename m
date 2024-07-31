From: "Dennis Wuitz" <dennish@wuitz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/22] python3Packages.retinaface: init at 0.0.17
Date: Wed, 31 Jul 2024 00:43:41 +0000
Message-ID: <331179.patch.e980e6aece27@nixpkgs.nixlore.dev>
In-Reply-To: <331179@nixpkgs.nixlore.dev>
References: <331179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331179/commits/e980e6aece27527d08d967178289bc86d3e8e135
X-GitHub-Login: DerDennisOP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/retinaface/default.nix     | 70 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 72 insertions(+)
 create mode 100644 pkgs/development/python-modules/retinaface/default.nix

diff --git a/pkgs/development/python-modules/retinaface/default.nix b/pkgs/development/python-modules/retinaface/default.nix
new file mode 100644
index 000000000000..fb5a1159823d
--- /dev/null
+++ b/pkgs/development/python-modules/retinaface/default.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  gdown,
+  keras,
+  numpy,
+  opencv4,
+  pillow,
+  pytestCheckHook,
+  pythonOlder,
+}:
+
+buildPythonPackage rec {
+  pname = "retinaface";
+  version = "0.0.17";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchFromGitHub {
+    owner = "serengil";
+    repo = "retinaface";
+    rev = "v${version}";
+    hash = "sha256-0s1CSGlK2bF1F2V/IuG2ZqD7CkNfHGvp1M5C3zDnuKs=";
+  };
+
+  postPatch = ''
+    # prevent collisions
+    substituteInPlace setup.py \
+      --replace-fail "data_files=[(\"\", [\"README.md\", \"requirements.txt\", \"package_info.json\"])]," ""
+
+    # https://github.com/tensorflow/tensorflow/issues/15736
+    substituteInPlace retinaface/RetinaFace.py \
+      --replace-fail "tensorflow." "tensorflow.python."
+
+    substituteInPlace retinaface/model/retinaface_model.py \
+      --replace-fail "tensorflow." "tensorflow.python." \
+      --replace-fail "BatchNormalization," "" \
+      --replace-fail "# configurations" "from keras.layers import BatchNormalization"
+  '';
+
+  checkPhase = ''
+    # Require internet connection
+    rm tests/test_actions.py
+    rm tests/test_align_first.py
+    rm tests/test_expand_face_area.py
+    runHook pytestCheckPhase
+  '';
+
+  propagatedBuildInputs = [
+    gdown
+    keras
+    numpy
+    opencv4
+    pillow
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "retinaface" ];
+
+  meta = with lib; {
+    description = "Deep Face Detection Library for Python";
+    homepage = "https://github.com/serengil/retinaface";
+    changelog = "https://github.com/serengil/retinaface/releases/tag/v${version}";
+    license = licenses.mit;
+    maintainers = with maintainers; [ derdennisop ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5f4752562740..9f14f3dbf1fb 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13596,6 +13596,8 @@ self: super: with self; {
 
   rethinkdb = callPackage ../development/python-modules/rethinkdb { };
 
+  retinaface = callPackage ../development/python-modules/retinaface { };
+
   retry = callPackage ../development/python-modules/retry { };
 
   retry-decorator = callPackage ../development/python-modules/retry-decorator { };
