From: "Mitchell Pleune" <mitchpleune@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.rapidocr-onnxruntime: rm broken tests with cudaSupport
Date: Mon, 17 Feb 2025 20:34:12 +0000
Message-ID: <382920.patch.cf7a150c2d56@nixpkgs.nixlore.dev>
In-Reply-To: <382920@nixpkgs.nixlore.dev>
References: <382920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382920/commits/cf7a150c2d5632720e4624d0492e5930f3416f3f
X-GitHub-Login: Pleune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These two tests segfault when onnxruntime is build with cudaSupport but
the system running the tests has no GPU available, like in the build
sandbox.
---
 .../python-modules/rapidocr-onnxruntime/default.nix           | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/rapidocr-onnxruntime/default.nix b/pkgs/development/python-modules/rapidocr-onnxruntime/default.nix
index 6e4f2c5d9137..9c1d0bf1db53 100644
--- a/pkgs/development/python-modules/rapidocr-onnxruntime/default.nix
+++ b/pkgs/development/python-modules/rapidocr-onnxruntime/default.nix
@@ -115,6 +115,10 @@ buildPythonPackage {
   disabledTests = [
     # Needs Internet access
     "test_long_img"
+  ] ++ lib.optionals onnxruntime.cudaSupport [
+    # segfault when built with cuda support but GPU is not availaible in build environment
+    "test_ort_cuda_warning"
+    "test_ort_dml_warning"
   ];
 
   meta = {
