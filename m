From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.clip-anytorch: add patch for setuptools
Date: Sun, 11 Aug 2024 06:13:40 +0000
Message-ID: <333860.patch.bc2dda1bece9@nixpkgs.nixlore.dev>
In-Reply-To: <333860@nixpkgs.nixlore.dev>
References: <333860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333860/commits/bc2dda1bece9c0c93901a1639334cf3999f45450
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/clip-anytorch/default.nix  | 37 +++++++++++--------
 1 file changed, 22 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/clip-anytorch/default.nix b/pkgs/development/python-modules/clip-anytorch/default.nix
index 97070159ef64..10e368985f79 100644
--- a/pkgs/development/python-modules/clip-anytorch/default.nix
+++ b/pkgs/development/python-modules/clip-anytorch/default.nix
@@ -2,22 +2,23 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-
-  # dependencies
+  fetchpatch,
   ftfy,
+  packaging,
+  pythonOlder,
   regex,
-  tqdm,
+  setuptools,
   torch,
   torchvision,
-
-  # tests
-  pytestCheckHook,
+  tqdm,
 }:
 
 buildPythonPackage rec {
   pname = "clip-anytorch";
   version = "2.6.0";
-  format = "setuptools";
+  pyproject = true;
+
+  disabled = pythonOlder "3.10";
 
   src = fetchFromGitHub {
     owner = "rom1504";
@@ -26,9 +27,21 @@ buildPythonPackage rec {
     hash = "sha256-4A8R9aEiOWC05uhMQslhVSkQ4hyjs6VsqkFi76miodY=";
   };
 
-  propagatedBuildInputs = [
+  patches = [
+    # Import packaging to be compatible with setuptools==70.0.0, https://github.com/rom1504/CLIP/pull/10
+    (fetchpatch {
+      name = "setuptools-comp.patch";
+      url = "https://github.com/rom1504/CLIP/pull/10/commits/8137d899035d889623f6b0a0a0faae88c549dc50.patch";
+      hash = "sha256-CIcuDk4QH+0g8YEa6TbKGjIcKJQqFviymVH68sKmsyk=";
+    })
+  ];
+
+  build-system = [ setuptools ];
+
+  dependencies = [
     ftfy
     regex
+    packaging
     tqdm
     torch
     torchvision
@@ -36,15 +49,9 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "clip" ];
 
-  # all tests require network access
+  # All tests require network access
   doCheck = false;
 
-  nativeCheckInputs = [ pytestCheckHook ];
-
-  preCheck = ''
-    export HOME=$TMPDIR
-  '';
-
   meta = with lib; {
     description = "Contrastive Language-Image Pretraining";
     homepage = "https://github.com/rom1504/CLIP";
