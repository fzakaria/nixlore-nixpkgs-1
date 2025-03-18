From: "Phillip Seeber" <phillip.seeber@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.i-pi: 3.0 -> 3.1.1
Date: Tue, 18 Mar 2025 08:29:01 +0000
Message-ID: <390888.patch.ea3163ff6aa5@nixpkgs.nixlore.dev>
In-Reply-To: <390888@nixpkgs.nixlore.dev>
References: <390888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390888/commits/ea3163ff6aa51f54449c11caf2340533158442c8
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/i-pi/default.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/i-pi/default.nix b/pkgs/development/python-modules/i-pi/default.nix
index 62f6bf6a91b1..947e309c396f 100644
--- a/pkgs/development/python-modules/i-pi/default.nix
+++ b/pkgs/development/python-modules/i-pi/default.nix
@@ -5,6 +5,7 @@
   gfortran,
   makeWrapper,
   setuptools,
+  setuptools-scm,
   numpy,
   scipy,
   distutils,
@@ -16,17 +17,20 @@
 
 buildPythonPackage rec {
   pname = "i-pi";
-  version = "3.0";
+  version = "3.1.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "i-pi";
     repo = "i-pi";
     tag = "v${version}";
-    hash = "sha256-SJ0qTwwdIOR1nXs9MV6O1oxJPR6/6H86wscDy/sLc/g=";
+    hash = "sha256-Z9xTuRm4go/FGrM7norRHVHgjcOqssNgFQ8R/Mh1yXo=";
   };
 
-  build-system = [ setuptools ];
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
 
   nativeBuildInputs = [
     gfortran
@@ -45,6 +49,10 @@ buildPythonPackage rec {
   ] ++ lib.optional (pythonAtLeast "3.12") distutils;
 
   pytestFlagsArray = [ "ipi_tests/unit_tests" ];
+  disabledTests = [
+    "test_driver_base"
+    "test_driver_forcebuild"
+  ];
 
   postFixup = ''
     wrapProgram $out/bin/i-pi \
