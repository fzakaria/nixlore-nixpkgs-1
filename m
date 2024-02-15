From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python311Packages.accelerate: equalize content
Date: Thu, 15 Feb 2024 10:50:51 +0000
Message-ID: <289014.patch.6252113c3ee6@nixpkgs.nixlore.dev>
In-Reply-To: <289014@nixpkgs.nixlore.dev>
References: <289014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289014/commits/6252113c3ee69774ae19467b95d74525df111192
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/accelerate/default.nix     | 29 ++++++++++++-------
 1 file changed, 18 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/accelerate/default.nix b/pkgs/development/python-modules/accelerate/default.nix
index f9a7be69f561..9d800b93aeba 100644
--- a/pkgs/development/python-modules/accelerate/default.nix
+++ b/pkgs/development/python-modules/accelerate/default.nix
@@ -1,20 +1,20 @@
-{ stdenv
-, lib
+{ lib
+, stdenv
 , buildPythonPackage
+, evaluate
 , fetchFromGitHub
 , fetchpatch
-, pythonAtLeast
-, pythonOlder
-, pytestCheckHook
-, setuptools
 , numpy
 , packaging
+, parameterized
 , psutil
+, pytestCheckHook
+, pythonAtLeast
+, pythonOlder
 , pyyaml
 , safetensors
+, setuptools
 , torch
-, evaluate
-, parameterized
 , transformers
 }:
 
@@ -27,12 +27,14 @@ buildPythonPackage rec {
 
   src = fetchFromGitHub {
     owner = "huggingface";
-    repo = pname;
+    repo = "accelerate";
     rev = "refs/tags/v${version}";
     hash = "sha256-l0RSBVAa2u3bGDLbg/e/1UP5WO8z2+YBqzwdviAcMA0=";
   };
 
-  nativeBuildInputs = [ setuptools ];
+  nativeBuildInputs = [
+    setuptools
+  ];
 
   propagatedBuildInputs = [
     numpy
@@ -49,11 +51,16 @@ buildPythonPackage rec {
     pytestCheckHook
     transformers
   ];
+
   preCheck = ''
     export HOME=$(mktemp -d)
     export PATH=$out/bin:$PATH
   '';
-  pytestFlagsArray = [ "tests" ];
+
+  pytestFlagsArray = [
+    "tests"
+  ];
+
   disabledTests = [
     # try to download data:
     "FeatureExamplesTests"
