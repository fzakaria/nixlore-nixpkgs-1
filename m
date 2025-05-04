From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.loopy: 2024.1 -> 2025.1
Date: Sun, 04 May 2025 18:33:10 +0000
Message-ID: <404179.patch.7585a99587b1@nixpkgs.nixlore.dev>
In-Reply-To: <404179@nixpkgs.nixlore.dev>
References: <404179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404179/commits/7585a99587b12c8cfd4bb18f4f56f6fb74b56218
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/loopy/default.nix          | 70 ++++++++++++-------
 1 file changed, 43 insertions(+), 27 deletions(-)

diff --git a/pkgs/development/python-modules/loopy/default.nix b/pkgs/development/python-modules/loopy/default.nix
index f8833a60ddfb..0be0d9802eb9 100644
--- a/pkgs/development/python-modules/loopy/default.nix
+++ b/pkgs/development/python-modules/loopy/default.nix
@@ -1,60 +1,75 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
-  codepy,
-  cgen,
-  colorama,
+  pythonOlder,
   fetchFromGitHub,
+  writableTmpDirAsHomeHook,
+
+  # build-system
+  hatchling,
+
+  # dependencies
+  pytools,
+  pymbolic,
   genpy,
-  immutables,
+  numpy,
+  cgen,
   islpy,
+  codepy,
+  colorama,
   mako,
-  numpy,
-  pymbolic,
-  pyopencl,
-  pyrsistent,
-  pythonOlder,
-  pytools,
-  setuptools,
+  constantdict,
   typing-extensions,
+
+  # optional-dependencies
+  pyopencl,
+  fparser,
+  ply,
 }:
 
 buildPythonPackage rec {
   pname = "loopy";
-  version = "2024.1";
+  version = "2025.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
+  disabled = pythonOlder "3.10";
 
   src = fetchFromGitHub {
     owner = "inducer";
     repo = "loopy";
     tag = "v${version}";
-    hash = "sha256-mU8vXEPR88QpJpzXZlZdDhMtlwIx5YpeYhXU8Vw2T9g=";
+    hash = "sha256-3Ebnje+EBw2Jdp2xLqffWx592OoUrSdRDXQkw6FpEzc=";
     fetchSubmodules = true; # submodule at `loopy/target/c/compyte`
   };
 
-  build-system = [ setuptools ];
+  build-system = [ hatchling ];
+
+  nativeBuildInputs = [ writableTmpDirAsHomeHook ];
 
   dependencies = [
-    codepy
-    cgen
-    colorama
+    pytools
+    pymbolic
     genpy
-    immutables
+    numpy
+    cgen
     islpy
+    codepy
+    colorama
     mako
-    numpy
-    pymbolic
-    pyopencl
-    pyrsistent
-    pytools
+    constantdict
     typing-extensions
   ];
 
-  postConfigure = ''
-    export HOME=$(mktemp -d)
-  '';
+  optional-dependencies = {
+    pyopencl = [
+      pyopencl
+    ];
+    fortran = [
+      fparser
+      ply
+    ];
+  };
 
   pythonImportsCheck = [ "loopy" ];
 
@@ -64,6 +79,7 @@ buildPythonPackage rec {
   meta = {
     description = "Code generator for array-based code on CPUs and GPUs";
     homepage = "https://github.com/inducer/loopy";
+    changelog = "https://github.com/inducer/loopy/releases/tag/${src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ tomasajt ];
   };
