From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/22] python312Packages.layoutparser: use opencv-python
Date: Sun, 03 Nov 2024 00:15:31 +0000
Message-ID: <353249.patch.542ca9b9aba7@nixpkgs.nixlore.dev>
In-Reply-To: <353249@nixpkgs.nixlore.dev>
References: <353249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353249/commits/542ca9b9aba714a597a08c18b815b54710ec4e81
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/layoutparser/default.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/layoutparser/default.nix b/pkgs/development/python-modules/layoutparser/default.nix
index 4a6c983e75ab..e6c5fcda855c 100644
--- a/pkgs/development/python-modules/layoutparser/default.nix
+++ b/pkgs/development/python-modules/layoutparser/default.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   # build inputs
   numpy,
-  opencv4,
+  opencv-python,
   scipy,
   pandas,
   pillow,
@@ -54,14 +54,9 @@ buildPythonPackage {
     hash = "sha256-qBzcIUmgnGy/Xn/B+7UrLrRhCvCkapL+ymqGS2sMVgA=";
   };
 
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace "opencv-python" "opencv"
-  '';
-
   propagatedBuildInputs = [
     numpy
-    opencv4
+    opencv-python
     scipy
     pandas
     pillow
