From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/22] python311Packages.mtcnn: use opencv-python
Date: Sun, 03 Nov 2024 00:15:32 +0000
Message-ID: <353249.patch.31d63d67a347@nixpkgs.nixlore.dev>
In-Reply-To: <353249@nixpkgs.nixlore.dev>
References: <353249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353249/commits/31d63d67a3479755412432c848959b60801bb5b6
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mtcnn/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/mtcnn/default.nix b/pkgs/development/python-modules/mtcnn/default.nix
index 1c25eeab5e1f..a82f386c6e5d 100644
--- a/pkgs/development/python-modules/mtcnn/default.nix
+++ b/pkgs/development/python-modules/mtcnn/default.nix
@@ -2,7 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  opencv4,
+  opencv-python,
   pytestCheckHook,
   pythonOlder,
   setuptools,
@@ -28,7 +28,6 @@ buildPythonPackage {
     substituteInPlace setup.py \
       --replace-fail "setup, setuptools" "setup, find_packages"\
       --replace-fail "setuptools.find_packages" "find_packages"\
-      --replace-fail "opencv-python>=4.1.0" ""\
       --replace-fail "keras>=2.0.0" ""\
       --replace-fail "tests_require=['nose']," ""
   '';
@@ -36,7 +35,7 @@ buildPythonPackage {
   build-system = [ setuptools ];
 
   dependencies = [
-    opencv4
+    opencv-python
     tensorflow
   ];
 
