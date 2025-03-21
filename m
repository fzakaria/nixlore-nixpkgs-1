From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.azure-ai-vision-imageanalysis: fix meta attributes
Date: Fri, 21 Mar 2025 21:42:34 +0000
Message-ID: <391959.patch.ff345e3e0583@nixpkgs.nixlore.dev>
In-Reply-To: <391959@nixpkgs.nixlore.dev>
References: <391959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391959/commits/ff345e3e058343965b5dfb7b2eba6c94a485d8ec
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../azure-ai-vision-imageanalysis/default.nix         | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/azure-ai-vision-imageanalysis/default.nix b/pkgs/development/python-modules/azure-ai-vision-imageanalysis/default.nix
index 0c56ff666530..fe71a257941b 100644
--- a/pkgs/development/python-modules/azure-ai-vision-imageanalysis/default.nix
+++ b/pkgs/development/python-modules/azure-ai-vision-imageanalysis/default.nix
@@ -5,7 +5,7 @@
   setuptools,
   azure-core,
   isodate,
-  pytestCheckHook,
+  typing-extensions,
 }:
 
 buildPythonPackage rec {
@@ -16,7 +16,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "Azure";
     repo = "azure-sdk-for-python";
-    rev = "refs/tags/azure-ai-vision-imageanalysis_${version}";
+    tag = "azure-ai-vision-imageanalysis_${version}";
     hash = "sha256-Hkj9mrjCc8Li8z6e1BjpzANRVx6+DjN0MhTLANMT78E=";
   };
 
@@ -27,6 +27,7 @@ buildPythonPackage rec {
   dependencies = [
     azure-core
     isodate
+    typing-extensions
   ];
 
   pythonImportsCheck = [ "azure.ai.vision.imageanalysis" ];
@@ -34,9 +35,9 @@ buildPythonPackage rec {
   doCheck = false; # cannot import 'devtools_testutils'
 
   meta = {
-    homepage = "https://github.com/Kalmat/PyMonCtl";
-    license = lib.licenses.bsd3;
-    description = "Cross-Platform toolkit to get info on and control monitors connected";
+    description = "Azure Image Analysis client library for Python";
+    homepage = "https://github.com/Azure/azure-sdk-for-python/tree/main/sdk/vision/azure-ai-vision-imageanalysis";
+    license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ sigmanificient ];
   };
 }
