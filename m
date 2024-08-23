From: "Troels Henriksen" <athas@sigkill.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages: fix pyopencl
Date: Fri, 23 Aug 2024 08:43:30 +0000
Message-ID: <336729.patch.56a16e5d2a66@nixpkgs.nixlore.dev>
In-Reply-To: <336729@nixpkgs.nixlore.dev>
References: <336729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336729/commits/56a16e5d2a66a4047827bc0fffa16e4d4b79bcb5
X-GitHub-Login: athas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before this commit, the package does not work, as the derivation
deletes the entire source code(?) in preBuild.

This commit removes that, and also reverts to using fetchPypi instead
of fetchFromGitHub. This is because the GitHub repository makes use of
submodules for certain build components.

Fixes #336722.
---
 .../development/python-modules/pyopencl/default.nix | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/pyopencl/default.nix b/pkgs/development/python-modules/pyopencl/default.nix
index 0f9e4808cb97..c133aa8a0f24 100644
--- a/pkgs/development/python-modules/pyopencl/default.nix
+++ b/pkgs/development/python-modules/pyopencl/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchFromGitHub,
+  fetchPypi,
   buildPythonPackage,
 
   # build-system
@@ -36,11 +36,9 @@ buildPythonPackage rec {
   version = "2024.2.6";
   format = "pyproject";
 
-  src = fetchFromGitHub {
-    owner = "inducer";
-    repo = "pyopencl";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-nP7ZAGeRXrjqDRWlc2SDP1hk1fseGeu9Zx0lOp9Pchs=";
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-zrm+7vC2Fi5gHAWSL+3im1CUVUpm60c8YQyrwUMIuoI=";
   };
 
   nativeBuildInputs = [
@@ -75,13 +73,12 @@ buildPythonPackage rec {
 
   preBuild = ''
     export HOME=$(mktemp -d)
-    rm -rf pyopencl
   '';
 
   # gcc: error: pygpu_language_opencl.cpp: No such file or directory
   doCheck = false;
 
-  pythonImportsCheck = [ "pyopencl" ];
+  pythonImportsCheck = [ "pyopencl" "pyopencl.array" ];
 
   meta = with lib; {
     description = "Python wrapper for OpenCL";
