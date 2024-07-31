From: "Dennis Wuitz" <dennish@wuitz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/22] temporary fixes
Date: Wed, 31 Jul 2024 00:43:54 +0000
Message-ID: <331179.patch.c2e5048111ad@nixpkgs.nixlore.dev>
In-Reply-To: <331179@nixpkgs.nixlore.dev>
References: <331179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331179/commits/c2e5048111ad2a0f02b935a68be2d1bb134eade0
X-GitHub-Login: DerDennisOP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/deepface/default.nix   | 4 ++--
 pkgs/development/python-modules/keras/default.nix      | 4 ++--
 pkgs/development/python-modules/mtcnn/default.nix      | 2 ++
 pkgs/development/python-modules/retinaface/default.nix | 2 ++
 pkgs/development/python-modules/tf-keras/default.nix   | 4 ++--
 5 files changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/deepface/default.nix b/pkgs/development/python-modules/deepface/default.nix
index 0823e07377e5..9736144f9d37 100644
--- a/pkgs/development/python-modules/deepface/default.nix
+++ b/pkgs/development/python-modules/deepface/default.nix
@@ -17,7 +17,7 @@
   requests,
   retinaface,
   setuptools,
-  tensorflow,
+  tensorflow-bin,
   tqdm,
 }:
 
@@ -101,7 +101,7 @@ buildPythonPackage rec {
     pillow
     requests
     retinaface
-    tensorflow
+    tensorflow-bin
     tqdm
   ];
 
diff --git a/pkgs/development/python-modules/keras/default.nix b/pkgs/development/python-modules/keras/default.nix
index b7256ec3ccd9..7b84bad293c2 100644
--- a/pkgs/development/python-modules/keras/default.nix
+++ b/pkgs/development/python-modules/keras/default.nix
@@ -18,7 +18,7 @@
   optree,
   packaging,
   rich,
-  tensorflow,
+  tensorflow-bin,
 }:
 
 buildPythonPackage rec {
@@ -50,7 +50,7 @@ buildPythonPackage rec {
     optree
     packaging
     rich
-    tensorflow
+    tensorflow-bin
   ];
 
   pythonImportsCheck = [
diff --git a/pkgs/development/python-modules/mtcnn/default.nix b/pkgs/development/python-modules/mtcnn/default.nix
index b3dbd42b801f..9a69209fcf96 100644
--- a/pkgs/development/python-modules/mtcnn/default.nix
+++ b/pkgs/development/python-modules/mtcnn/default.nix
@@ -3,6 +3,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   keras,
+  tf-keras,
   opencv4,
   pythonOlder,
   setuptools,
@@ -41,6 +42,7 @@ buildPythonPackage {
 
   propagatedBuildInputs = [
     keras
+    tf-keras
     opencv4
   ];
 
diff --git a/pkgs/development/python-modules/retinaface/default.nix b/pkgs/development/python-modules/retinaface/default.nix
index 0ff54253117d..b5949e3677b3 100644
--- a/pkgs/development/python-modules/retinaface/default.nix
+++ b/pkgs/development/python-modules/retinaface/default.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   gdown,
   keras,
+  tf-keras,
   numpy,
   opencv4,
   pillow,
@@ -53,6 +54,7 @@ buildPythonPackage rec {
   propagatedBuildInputs = [
     gdown
     keras
+    tf-keras
     numpy
     opencv4
     pillow
diff --git a/pkgs/development/python-modules/tf-keras/default.nix b/pkgs/development/python-modules/tf-keras/default.nix
index a2f8581ff29e..21d54b3a9ee5 100644
--- a/pkgs/development/python-modules/tf-keras/default.nix
+++ b/pkgs/development/python-modules/tf-keras/default.nix
@@ -6,7 +6,7 @@
   setuptools,
   wheel,
   numpy,
-  tensorflow,
+  tensorflow-bin,
   pytestCheckHook,
 }:
 
@@ -40,7 +40,7 @@ buildPythonPackage rec {
 
   dependencies = [
     numpy
-    tensorflow
+    tensorflow-bin
   ];
 
   pythonImportsCheck = [ "tf_keras" ];
