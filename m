From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.highdicom: 0.22.0 -> 0.23.1
Date: Sun, 12 Jan 2025 15:12:53 +0000
Message-ID: <373214.patch.e9d0f59a5925@nixpkgs.nixlore.dev>
In-Reply-To: <373214@nixpkgs.nixlore.dev>
References: <373214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373214/commits/e9d0f59a5925a165677e9a7c620e419c3ee3ece3
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/highdicom/default.nix      | 31 ++++++++++++++++---
 1 file changed, 27 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/highdicom/default.nix b/pkgs/development/python-modules/highdicom/default.nix
index 40320035f53e..fd3a9318b8ca 100644
--- a/pkgs/development/python-modules/highdicom/default.nix
+++ b/pkgs/development/python-modules/highdicom/default.nix
@@ -10,6 +10,7 @@
   pydicom,
   pylibjpeg,
   pylibjpeg-libjpeg,
+  setuptools,
 }:
 
 let
@@ -22,19 +23,23 @@ let
 in
 buildPythonPackage rec {
   pname = "highdicom";
-  version = "0.22.0";
+  version = "0.23.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
+  disabled = pythonOlder "3.10";
 
   src = fetchFromGitHub {
     owner = "MGHComputationalPathology";
     repo = "highdicom";
     tag = "v${version}";
-    hash = "sha256-KHSJWEnm8u0xHkeeLF/U7MY4FfiWb6Q0GQQy2w1mnKw=";
+    hash = "sha256-LrsG85/bpqIEP++LgvyaVyw4tMsuUTtHNwWl7apuToM=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
     numpy
     pillow
     pillow-jpls
@@ -49,6 +54,10 @@ buildPythonPackage rec {
     ];
   };
 
+  pythonRemoveDeps = [
+    "pyjpegls" # not directly used
+  ];
+
   nativeCheckInputs = [ pytestCheckHook ] ++ optional-dependencies.libjpeg;
   preCheck = ''
     export HOME=$TMP/test-home
@@ -56,6 +65,20 @@ buildPythonPackage rec {
     ln -s ${test_data}/data_store/data $HOME/.pydicom/data
   '';
 
+  disabledTests = [
+    # require pyjpegls
+    "test_jpegls_monochrome"
+    "test_jpegls_rgb"
+    "test_jpeglsnearlossless_monochrome"
+    "test_jpeglsnearlossless_rgb"
+    "test_multi_frame_sm_image_ushort_encapsulated_jpegls"
+    "test_monochrome_jpegls"
+    "test_monochrome_jpegls_near_lossless"
+    "test_rgb_jpegls"
+    "test_construction_autotile"
+    "test_pixel_types_fractional"
+  ];
+
   pythonImportsCheck = [
     "highdicom"
     "highdicom.legacy"
