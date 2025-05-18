From: "Leah Amelia Chen" <hi@pluie.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.rapidocr-onnxruntime: 1.4.4 -> 2.1.0
Date: Sun, 18 May 2025 00:12:40 +0000
Message-ID: <408208.patch.f36ece2a4790@nixpkgs.nixlore.dev>
In-Reply-To: <408208@nixpkgs.nixlore.dev>
References: <408208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408208/commits/f36ece2a4790ef1862708d33aa32c88f77e9bd30
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../rapidocr-onnxruntime/default.nix          | 23 +++++--------------
 1 file changed, 6 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/python-modules/rapidocr-onnxruntime/default.nix b/pkgs/development/python-modules/rapidocr-onnxruntime/default.nix
index 6e4f2c5d9137..e0af42135d96 100644
--- a/pkgs/development/python-modules/rapidocr-onnxruntime/default.nix
+++ b/pkgs/development/python-modules/rapidocr-onnxruntime/default.nix
@@ -21,13 +21,13 @@
   requests,
 }:
 let
-  version = "1.4.4";
+  version = "2.1.0";
 
   src = fetchFromGitHub {
     owner = "RapidAI";
     repo = "RapidOCR";
     tag = "v${version}";
-    hash = "sha256-x0VELDKOffxbV3v0aDFJFuDC4YfsGM548XWgINmRc3M=";
+    hash = "sha256-4R2rOCfnhElII0+a5hnvbn+kKQLEtH1jBvfFdxpLEBk=";
   };
 
   models =
@@ -101,21 +101,10 @@ buildPythonPackage {
 
   pythonImportsCheck = [ "rapidocr_onnxruntime" ];
 
-  nativeCheckInputs = [
-    pytestCheckHook
-    requests
-  ];
-
-  # These are tests for different backends.
-  disabledTestPaths = [
-    "tests/test_vino.py"
-    "tests/test_paddle.py"
-  ];
-
-  disabledTests = [
-    # Needs Internet access
-    "test_long_img"
-  ];
+  # As of version 2.1.0, 61 out of 70 tests require internet access.
+  # It's just not plausible to manually pick out ones that actually work
+  # in a hermetic build environment anymore :(
+  doCheck = false;
 
   meta = {
     # This seems to be related to https://github.com/microsoft/onnxruntime/issues/10038
