From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyssim: modernize
Date: Thu, 03 Apr 2025 10:30:46 +0000
Message-ID: <395720.patch.42e24c68e0d1@nixpkgs.nixlore.dev>
In-Reply-To: <395720@nixpkgs.nixlore.dev>
References: <395720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395720/commits/42e24c68e0d1e771ebc7c5027a09244f516c85fe
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyssim/default.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pyssim/default.nix b/pkgs/development/python-modules/pyssim/default.nix
index a0145c30c553..1d49929d2710 100644
--- a/pkgs/development/python-modules/pyssim/default.nix
+++ b/pkgs/development/python-modules/pyssim/default.nix
@@ -7,12 +7,17 @@
   pillow,
   pywavelets,
   fetchpatch,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "pyssim";
   version = "0.7";
-  format = "setuptools";
+  pyproject = true;
+
+  build-system = [
+    setuptools
+  ];
 
   dependencies = [
     numpy
@@ -24,8 +29,8 @@ buildPythonPackage rec {
   # PyPI tarball doesn't contain test images so let's use GitHub
   src = fetchFromGitHub {
     owner = "jterrace";
-    repo = pname;
-    rev = "v${version}";
+    repo = "pyssim";
+    tag = "v${version}";
     sha256 = "sha256-LDNIugQeRqNsAZ5ZxS/NxHokEAwefpfRutTRpR0IcXk=";
   };
 
@@ -39,17 +44,20 @@ buildPythonPackage rec {
 
   # Tests are copied from .github/workflows/python-package.yml
   checkPhase = ''
+    runHook preCheck
     $out/bin/pyssim test-images/test1-1.png test-images/test1-1.png | grep 1
     $out/bin/pyssim test-images/test1-1.png test-images/test1-2.png | grep 0.998
     $out/bin/pyssim test-images/test1-1.png "test-images/*" | grep -E " 1| 0.998| 0.672| 0.648" | wc -l | grep 4
     $out/bin/pyssim --cw --width 128 --height 128 test-images/test1-1.png test-images/test1-1.png | grep 1
     $out/bin/pyssim --cw --width 128 --height 128 test-images/test3-orig.jpg test-images/test3-rot.jpg | grep 0.938
+    runHook postCheck
   '';
 
   meta = {
     description = "Module for computing Structured Similarity Image Metric (SSIM) in Python";
     mainProgram = "pyssim";
     homepage = "https://github.com/jterrace/pyssim";
+    changelog = "https://github.com/jterrace/pyssim/blob/${src.tag}/CHANGES.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ jluttine ];
   };
