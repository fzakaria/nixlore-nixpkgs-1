From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] python312Packages.torch-bin: sort inputs correctly
Date: Wed, 04 Sep 2024 22:24:30 +0000
Message-ID: <339642.patch.69960432b814@nixpkgs.nixlore.dev>
In-Reply-To: <339642@nixpkgs.nixlore.dev>
References: <339642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339642/commits/69960432b81421a5854e50b313575481f3c24f4b
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/torch/bin.nix | 37 +++++++++++--------
 1 file changed, 22 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/torch/bin.nix b/pkgs/development/python-modules/torch/bin.nix
index 4ecaac16be18..216bde861e76 100644
--- a/pkgs/development/python-modules/torch/bin.nix
+++ b/pkgs/development/python-modules/torch/bin.nix
@@ -1,27 +1,34 @@
 {
   lib,
   stdenv,
-  buildPythonPackage,
-  autoAddDriverRunpath,
-  fetchurl,
   python,
-  pythonAtLeast,
+  buildPythonPackage,
   pythonOlder,
+  pythonAtLeast,
+  fetchurl,
+
+  # nativeBuildInputs
   addDriverRunpath,
-  callPackage,
+  autoAddDriverRunpath,
+  autoPatchelfHook,
+
+  # buildInputs
   cudaPackages,
+
+  # dependencies
+  filelock,
   future,
+  jinja2,
+  networkx,
   numpy,
-  autoPatchelfHook,
   pyyaml,
   requests,
   setuptools,
-  typing-extensions,
   sympy,
-  jinja2,
-  networkx,
-  filelock,
+  typing-extensions,
   triton,
+
+  callPackage,
 }:
 
 let
@@ -44,8 +51,8 @@ buildPythonPackage {
 
   nativeBuildInputs = lib.optionals stdenv.isLinux [
     addDriverRunpath
-    autoPatchelfHook
     autoAddDriverRunpath
+    autoPatchelfHook
   ];
 
   buildInputs = lib.optionals stdenv.isLinux (
@@ -77,16 +84,16 @@ buildPythonPackage {
   ];
 
   dependencies = [
+    filelock
     future
+    jinja2
+    networkx
     numpy
     pyyaml
     requests
     setuptools
-    typing-extensions
     sympy
-    jinja2
-    networkx
-    filelock
+    typing-extensions
   ] ++ lib.optionals (stdenv.isLinux && stdenv.isx86_64) [ triton ];
 
   postInstall = ''
