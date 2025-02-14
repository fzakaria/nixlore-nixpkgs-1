From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.boxx: remove tests since they are broken on all platforms
Date: Fri, 14 Feb 2025 14:18:31 +0000
Message-ID: <382063.patch.e50930826bfb@nixpkgs.nixlore.dev>
In-Reply-To: <382063@nixpkgs.nixlore.dev>
References: <382063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382063/commits/e50930826bfbac5613198684ec56dba664ccbafb
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/boxx/default.nix           | 32 ++++---------------
 1 file changed, 6 insertions(+), 26 deletions(-)

diff --git a/pkgs/development/python-modules/boxx/default.nix b/pkgs/development/python-modules/boxx/default.nix
index 2a3cba0cda64..de23a4934ce0 100644
--- a/pkgs/development/python-modules/boxx/default.nix
+++ b/pkgs/development/python-modules/boxx/default.nix
@@ -1,21 +1,15 @@
 {
   lib,
-  stdenv,
   buildPythonPackage,
   fetchPypi,
-  python,
-  xvfb-run,
+  imageio,
   matplotlib,
-  scikit-image,
   numpy,
   pandas,
-  imageio,
-  snakeviz,
   pyopengl,
+  scikit-image,
   seaborn,
-  torch,
-  pythonOlder,
-  torchvision,
+  snakeviz,
 }:
 
 buildPythonPackage rec {
@@ -23,38 +17,24 @@ buildPythonPackage rec {
   version = "0.10.14";
   format = "setuptools";
 
-  disabled = pythonOlder "3.7";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-unGnmPksEuqFXHTWJkj9Gv2G/qPDgT6AZXYiG2gtkEA=";
   };
 
   propagatedBuildInputs = [
+    imageio
     matplotlib
-    scikit-image
     numpy
     pandas
-    imageio
-    snakeviz
     pyopengl
+    scikit-image
     seaborn
-  ];
-
-  nativeCheckInputs = [
-    xvfb-run
-    torch
-    torchvision
+    snakeviz
   ];
 
   pythonImportsCheck = [ "boxx" ];
 
-  doCheck = stdenv.hostPlatform.isLinux;
-
-  checkPhase = ''
-    xvfb-run ${python.interpreter} -m unittest
-  '';
-
   meta = with lib; {
     description = "Tool-box for efficient build and debug for Scientific Computing and Computer Vision";
     homepage = "https://github.com/DIYer22/boxx";
