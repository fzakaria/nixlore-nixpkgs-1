From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.llama-cpp-python: 0.3.6 -> 0.3.8
Date: Fri, 21 Mar 2025 15:12:07 +0000
Message-ID: <391734.rc2007795772@nixpkgs.nixlore.dev>
In-Reply-To: <391734.patch.7e69ba35c22e@nixpkgs.nixlore.dev>
References: <391734@nixpkgs.nixlore.dev> <391734.patch.7e69ba35c22e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391734#discussion_r2007795772
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/llama-cpp-python/default.nix b/pkgs/development/python-modules/llama-cpp-python/default.nix
> @@ -85,6 +78,7 @@ buildPythonPackage rec {
>    nativeBuildInputs = [
>      cmake
>      ninja
> +    git

Instead of this, consider defining the variable that circumvents git revision extraction:

```
diff --git a/pkgs/development/python-modules/llama-cpp-python/default.nix b/pkgs/development/python-modules/llama-cpp-python/default.nix
index 115c533479f7..b7868efdcec0 100644
--- a/pkgs/development/python-modules/llama-cpp-python/default.nix
+++ b/pkgs/development/python-modules/llama-cpp-python/default.nix
@@ -8,7 +8,6 @@
 
   # nativeBuildInputs
   cmake,
-  git,
   ninja,
 
   # build-system
@@ -65,7 +64,7 @@ buildPythonPackage rec {
     # -mcpu, breaking linux build as follows:
     #
     # cc1: error: unknown value ‘native+nodotprod+noi8mm+nosve’ for ‘-mcpu’
-    [ "-DGGML_NATIVE=off" ]
+    [ "-DGGML_NATIVE=off" "-DGGML_BUILD_NUMBER=1" ]
     ++ lib.optionals cudaSupport [
       "-DGGML_CUDA=on"
       "-DCUDAToolkit_ROOT=${lib.getDev cudaPackages.cuda_nvcc}"
@@ -78,7 +77,6 @@ buildPythonPackage rec {
   nativeBuildInputs = [
     cmake
     ninja
-    git
   ];
 
   build-system = [
```

The final cmake version file suggests that the build system fails to extract the revision from git anyway, since we don't checkout submodules deeply. See:

```
$ grep PACKAGE_VERSION result/lib/python3.12/site-packages/lib/cmake/ggml/ggml-version.cmake | grep '^set'
set(PACKAGE_VERSION "0.0.")
```

If you think we should have the version populated properly, then we should do:

```
diff --git a/pkgs/development/python-modules/llama-cpp-python/default.nix b/pkgs/development/python-modules/llama-cpp-python/default.nix
index 115c533479f7..03f136e8f0e7 100644
--- a/pkgs/development/python-modules/llama-cpp-python/default.nix
+++ b/pkgs/development/python-modules/llama-cpp-python/default.nix
@@ -48,8 +48,9 @@ buildPythonPackage rec {
     owner = "abetlen";
     repo = "llama-cpp-python";
     tag = "v${version}";
-    hash = "sha256-F1E1c2S1iIL3HX/Sot/uIIrOWvfPU1dCrHx14A1Jn9E=";
+    hash = "sha256-KLlm0rHOqEB90XXxJj+tunO6Nxyy/WUoTbhnkfmalAw=";
     fetchSubmodules = true;
+    deepClone = true;
   };
   # src = /home/gaetan/llama-cpp-python;
 
```

With that, the version is correctly populated:

```
$ grep PACKAGE_VERSION result/lib/python3.12/site-packages/lib/cmake/ggml/ggml-version.cmake | grep '^set'
set(PACKAGE_VERSION "0.0.4875")
```
