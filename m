From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/22] python310Packages.bpycv: use opencv-python
Date: Sun, 03 Nov 2024 00:15:30 +0000
Message-ID: <353249.patch.a6640c450c06@nixpkgs.nixlore.dev>
In-Reply-To: <353249@nixpkgs.nixlore.dev>
References: <353249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353249/commits/a6640c450c06a2a1b6f2bfdb445708af8ff4b63b
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bpycv/default.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/bpycv/default.nix b/pkgs/development/python-modules/bpycv/default.nix
index e4ad37696e25..923c4d0ced49 100644
--- a/pkgs/development/python-modules/bpycv/default.nix
+++ b/pkgs/development/python-modules/bpycv/default.nix
@@ -8,7 +8,7 @@
   fetchFromGitHub,
   fetchPypi,
   minexr,
-  opencv4,
+  opencv-python,
   requests,
   runCommand,
   zcs,
@@ -29,14 +29,10 @@ buildPythonPackage rec {
     minexr
     zcs
     requests
-    opencv4
+    opencv-python
     boxx
   ];
 
-  postPatch = ''
-    sed -i 's/opencv-python//g' requirements.txt
-  '';
-
   # pythonImportsCheck = [ "bpycv" ]; # this import depends on bpy that is only available inside blender
   doCheck = false;
 
