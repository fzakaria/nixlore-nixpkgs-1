From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.glymur: 0.13.4 -> 0.13.6
Date: Mon, 13 Jan 2025 12:46:00 +0000
Message-ID: <373431.patch.16d18d70dfb4@nixpkgs.nixlore.dev>
In-Reply-To: <373431@nixpkgs.nixlore.dev>
References: <373431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373431/commits/16d18d70dfb40648236334c1d258e88ffc1b7790
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/quintusdias/glymur/compare/refs/tags/v0.13.6...v0.13.6

Changelog: https://github.com/quintusdias/glymur/blob/refs/tags/v0.13.6/CHANGES.txt
---
 .../python-modules/glymur/default.nix         | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/glymur/default.nix b/pkgs/development/python-modules/glymur/default.nix
index aa8571601709..d5fdb4fd0242 100644
--- a/pkgs/development/python-modules/glymur/default.nix
+++ b/pkgs/development/python-modules/glymur/default.nix
@@ -2,34 +2,41 @@
   lib,
   stdenv,
   buildPythonPackage,
-  substituteAll,
+  fetchFromGitHub,
+  fetchpatch,
   glibc,
   libtiff,
-  openjpeg,
-  fetchFromGitHub,
   lxml,
   numpy,
+  openjpeg,
   pytestCheckHook,
   pythonOlder,
   scikit-image,
   setuptools,
+  substituteAll,
 }:
 
 buildPythonPackage rec {
   pname = "glymur";
-  version = "0.13.4";
+  version = "0.13.6";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
+  disabled = pythonOlder "3.10";
 
   src = fetchFromGitHub {
     owner = "quintusdias";
     repo = "glymur";
     tag = "v${version}";
-    hash = "sha256-RzRZuSNvlUrB+J93a1ob7dDMacZB082JwVHQ9Fce2JA=";
+    hash = "sha256-tIvDhlFPpDxC3CgBDT0RN9MM8ycY+J1hjcLXzx14Zhs=";
   };
 
   patches = [
+    # Numpy 2.x compatibility, https://github.com/quintusdias/glymur/pull/675
+    (fetchpatch {
+      name = "numpy2-compat.patch";
+      url = "https://github.com/quintusdias/glymur/commit/89b159299035ebb05776c3b90278f410ca6dba64.patch";
+      hash = "sha256-C/Q5WZmW5YtN3U8fxKljfqwKHtFLfR2LQ69Tj8SuIWg=";
+    })
     (substituteAll {
       src = ./set-lib-paths.patch;
       openjp2_lib = "${lib.getLib openjpeg}/lib/libopenjp2${stdenv.hostPlatform.extensions.sharedLibrary}";
