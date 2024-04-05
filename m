From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: onnxruntime
Date: Fri, 05 Apr 2024 23:55:40 +0000
Message-ID: <301949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301949
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

on current unstable d8fe5e6c92d0d190646fb9f1056741a229980089, onnxruntime build seems to never end ?
On my 24GB ram desktop, desktop freezes I have to reboot. I tried building it on a 32 cores 128GB Ram with same result. The build takes all the ram and cpu and then the server becomes irresponsive I had to reboot it.

I might have waited at most 2 hours. I can't know if the build progresses, I lose feedback on freeze.

Steps to reproduce the behavior:
enable config.cudaSupport then `nix-build -A onnxruntime`

### Build log

### Additional context

My X problem is to compile local-ai with cuda support. (with_cublas = true, see https://github.com/NixOS/nixpkgs/pull/301780).
I thought I would try to bump it but I hit repeatedly cmake errors and I thought I would ask for some help since I dont know that area much. Here is the patch I have so far:
```
diff --git a/pkgs/development/libraries/onnxruntime/default.nix b/pkgs/development/libraries/onnxruntime/default.nix
index 4ece5feea365..f713149fc3a4 100644
--- a/pkgs/development/libraries/onnxruntime/default.nix
+++ b/pkgs/development/libraries/onnxruntime/default.nix
@@ -24,7 +24,7 @@
 
 
 let
-  version = "1.16.3";
+  version = "1.17.1";
 
   stdenv = throw "Use effectiveStdenv instead";
   effectiveStdenv = if cudaSupport then cudaPackages.backendStdenv else inputs.stdenv;
@@ -92,7 +92,7 @@ effectiveStdenv.mkDerivation rec {
     owner = "microsoft";
     repo = "onnxruntime";
     rev = "refs/tags/v${version}";
-    hash = "sha256-bTW9Pc3rvH+c8VIlDDEtAXyA3sajVyY5Aqr6+SxaMF4=";
+    hash = "sha256-wRmghKjRqcZdOQ0SdbpCpCa0uwpWqULs55QcLy7hNQo=";
     fetchSubmodules = true;
   };
 
@@ -104,11 +104,11 @@ effectiveStdenv.mkDerivation rec {
     # - always try find_package first (FIND_PACKAGE_ARGS),
     # - use MakeAvailable instead of the low-level Populate,
     # - use Eigen3::Eigen as the target name (as declared by libeigen/eigen).
-    ./0001-eigen-allow-dependency-injection.patch
+    # ./0001-eigen-allow-dependency-injection.patch
   ] ++ lib.optionals cudaSupport [
     # We apply the referenced 1064.patch ourselves to our nix dependency.
     #  FIND_PACKAGE_ARGS for CUDA was added in https://github.com/microsoft/onnxruntime/commit/87744e5 so it might be possible to delete this patch after upgrading to 1.17.0
-    ./nvcc-gsl.patch
+    # ./nvcc-gsl.patch
   ];
 
   nativeBuildInputs = [
@@ -148,6 +148,7 @@ effectiveStdenv.mkDerivation rec {
     libcufft # cufft.h
     cudnn # cudnn.h
     cuda_cudart
+    nccl
   ]);
 
   nativeCheckInputs = lib.optionals pythonSupport (with python3Packages; [
```
### Notify maintainers

### Metadata
cc @NiklasGollenstede since I saw you laste edited it in https://github.com/NixOS/nixpkgs/pull/291874
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/301949
