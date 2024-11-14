From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.chainer: fix build
Date: Thu, 14 Nov 2024 12:32:49 +0000
Message-ID: <355898.patch.955168be69fe@nixpkgs.nixlore.dev>
In-Reply-To: <355898@nixpkgs.nixlore.dev>
References: <355898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355898/commits/955168be69fedd2532b6e48002c9d9099d379c53
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/chainer/default.nix        | 21 ++++++++++++-------
 1 file changed, 14 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/chainer/default.nix b/pkgs/development/python-modules/chainer/default.nix
index 0ca1a2343941..789b0594c152 100644
--- a/pkgs/development/python-modules/chainer/default.nix
+++ b/pkgs/development/python-modules/chainer/default.nix
@@ -7,18 +7,19 @@
   fetchFromGitHub,
   filelock,
   mock,
-  numpy,
   protobuf,
   pytestCheckHook,
   pythonOlder,
   six,
+  setuptools,
+  numpy,
   typing-extensions,
 }:
 
 buildPythonPackage rec {
   pname = "chainer";
   version = "7.8.1.post1";
-  format = "setuptools";
+  build-system = [ setuptools ];
 
   disabled = pythonOlder "3.7";
 
@@ -29,12 +30,18 @@ buildPythonPackage rec {
     hash = "sha256-epwnExmyCWmwaOz+mJnAl1peEeHLBdQGC62BlLfSTQQ=";
   };
 
-  propagatedBuildInputs = [
+  postPatch = ''
+    substituteInPlace chainer/_environment_check.py \
+      --replace-fail "import numpy.distutils.system_info" "import numpy" \
+      --replace-fail "numpy.distutils.system_info" "numpy.__config__.get_info"
+  '';
+
+  dependencies = [
     filelock
-    numpy
     protobuf
     six
     typing-extensions
+    numpy
   ] ++ lib.optionals cudaSupport [ cupy ];
 
   nativeCheckInputs = [
@@ -60,10 +67,10 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "chainer" ];
 
-  meta = with lib; {
+  meta = {
     description = "Flexible framework of neural networks for deep learning";
     homepage = "https://chainer.org/";
-    license = licenses.mit;
-    maintainers = with maintainers; [ hyphon81 ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ hyphon81 ];
   };
 }
