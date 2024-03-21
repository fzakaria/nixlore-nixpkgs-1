From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python3Packages.torch: cuda: support dlopen(libnvrtc)
Date: Thu, 21 Mar 2024 00:44:54 +0000
Message-ID: <297590.patch.e5dc228f51a1@nixpkgs.nixlore.dev>
In-Reply-To: <297590@nixpkgs.nixlore.dev>
References: <297590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297590/commits/e5dc228f51a10259f237689595a585d9853e8754
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes https://github.com/NixOS/nixpkgs/issues/296179
---
 pkgs/development/python-modules/torch/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/torch/default.nix b/pkgs/development/python-modules/torch/default.nix
index 10eecd1de99b..2f2287d663c3 100644
--- a/pkgs/development/python-modules/torch/default.nix
+++ b/pkgs/development/python-modules/torch/default.nix
@@ -337,6 +337,8 @@ in buildPythonPackage rec {
     pybind11
     pythonRelaxDepsHook
     removeReferencesTo
+  ] ++ lib.optionals stdenv.hostPlatform.isLinux [
+    cudaPackages.autoFixElfFiles
   ] ++ lib.optionals cudaSupport (with cudaPackages; [
     autoAddDriverRunpath
     cuda_nvcc
@@ -488,6 +490,10 @@ in buildPythonPackage rec {
     install_name_tool -change @rpath/libc10.dylib $lib/lib/libc10.dylib $lib/lib/libshm.dylib
   '';
 
+  elfAddRunpaths = lib.optionals cudaSupport [
+    "${lib.getLib cudaPackages.cuda_nvrtc}/lib"
+  ];
+
   # Builds in 2+h with 2 cores, and ~15m with a big-parallel builder.
   requiredSystemFeatures = [ "big-parallel" ];
 
