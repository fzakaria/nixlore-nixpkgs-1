From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.moviepy: format with nixfmt
Date: Sat, 18 May 2024 19:58:13 +0000
Message-ID: <312733.patch.dcab6ab9b3e7@nixpkgs.nixlore.dev>
In-Reply-To: <312733@nixpkgs.nixlore.dev>
References: <312733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312733/commits/dcab6ab9b3e779aa3f8c80c04edb3a3f842b0bc6
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/moviepy/default.nix        | 45 +++++++++----------
 1 file changed, 21 insertions(+), 24 deletions(-)

diff --git a/pkgs/development/python-modules/moviepy/default.nix b/pkgs/development/python-modules/moviepy/default.nix
index f7145ce9656c..01b6a7086ab8 100644
--- a/pkgs/development/python-modules/moviepy/default.nix
+++ b/pkgs/development/python-modules/moviepy/default.nix
@@ -1,21 +1,22 @@
-{ lib
-, buildPythonPackage
-, decorator
-, fetchFromGitHub
-, imageio
-, imageio-ffmpeg
-, matplotlib
-, numpy
-, proglog
-, pytestCheckHook
-, pythonOlder
-, requests
-, scikit-image
-, scikit-learn
-, scipy
-, setuptools
-, tqdm
-, youtube-dl
+{
+  lib,
+  buildPythonPackage,
+  decorator,
+  fetchFromGitHub,
+  imageio,
+  imageio-ffmpeg,
+  matplotlib,
+  numpy,
+  proglog,
+  pytestCheckHook,
+  pythonOlder,
+  requests,
+  scikit-image,
+  scikit-learn,
+  scipy,
+  setuptools,
+  tqdm,
+  youtube-dl,
 }:
 
 buildPythonPackage rec {
@@ -37,9 +38,7 @@ buildPythonPackage rec {
       --replace-fail "decorator>=4.0.2,<5.0" "decorator>=4.0.2,<6.0"
   '';
 
-  build-system = [
-    setuptools
-  ];
+  build-system = [ setuptools ];
 
   dependencies = [
     decorator
@@ -65,9 +64,7 @@ buildPythonPackage rec {
     pytestCheckHook
   ] ++ lib.flatten (builtins.attrValues passthru.optional-dependencies);
 
-  pythonImportsCheck = [
-    "moviepy"
-  ];
+  pythonImportsCheck = [ "moviepy" ];
 
   disabledTests = [
     "test_cuts1"
