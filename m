From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python312Packages.onnxruntime-tools: cleanup
Date: Fri, 23 May 2025 15:11:52 +0000
Message-ID: <410199.patch.c6fd516649e2@nixpkgs.nixlore.dev>
In-Reply-To: <410199@nixpkgs.nixlore.dev>
References: <410199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410199/commits/c6fd516649e2da02c4609815216519fa5ed0b4ac
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/onnxruntime-tools/default.nix          | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/onnxruntime-tools/default.nix b/pkgs/development/python-modules/onnxruntime-tools/default.nix
index 462cdb7f2336..ac4a7b830795 100644
--- a/pkgs/development/python-modules/onnxruntime-tools/default.nix
+++ b/pkgs/development/python-modules/onnxruntime-tools/default.nix
@@ -29,7 +29,7 @@ buildPythonPackage rec {
     hash = "sha256-Hf+Ii1xIKsW8Yn8S4QhEX+/LPWAMQ/Y2M5dTFv5hetg=";
   };
 
-  propagatedBuildInputs = [
+  dependencies = [
     coloredlogs
     numpy
     onnx
@@ -42,10 +42,10 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "onnxruntime_tools" ];
 
-  meta = with lib; {
+  meta = {
     description = "Transformers Model Optimization Tool of ONNXRuntime";
     homepage = "https://pypi.org/project/onnxruntime-tools/";
-    license = with licenses; [ mit ];
-    maintainers = with maintainers; [ happysalada ];
+    license = with lib.licenses; [ mit ];
+    maintainers = with lib.maintainers; [ happysalada ];
   };
 }
