From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cusparselt: init at 0.7.1
Date: Wed, 19 Mar 2025 09:56:12 +0000
Message-ID: <390863.c2735989274@nixpkgs.nixlore.dev>
In-Reply-To: <390863@nixpkgs.nixlore.dev>
References: <390863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390863#issuecomment-2735989274
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am trying to build torch-2.6.0 from https://github.com/NixOS/nixpkgs/pull/377785 on top of this PR using the following patch (I also tried `cusparselt` instead of `cusparselt.lib`):
``` patch
diff --git a/pkgs/development/python-modules/torch/default.nix b/pkgs/development/python-modules/torch/default.nix
index f961705a4af59..69ce99693347b 100644
--- a/pkgs/development/python-modules/torch/default.nix
+++ b/pkgs/development/python-modules/torch/default.nix
@@ -476,6 +476,7 @@ buildPythonPackage rec {
         cuda_nvml_dev # <nvml.h>
         cuda_nvrtc
         cuda_nvtx # -llibNVToolsExt
+        cusparselt.lib
         libcublas
         libcufft
         libcurand

```
but the following error still persist:
```
error: auto-patchelf could not satisfy dependency libcusparseLt.so.0 wanted by /nix/store/90xjhvjdbli1b0vcqcq6if9hr2qgkvpp-python3.12-torch-2.6.0/lib/python3.12/site-packages/torch/lib/libtorch_cuda.so
```
The file does exists on my machine:
``` bash
$ ls /nix/store/0fxpjwfi41vrsh2qd5c30g018kdffzld-libcusparse_lt-0.7.1.0-lib/lib/
libcusparseLt.so  libcusparseLt.so.0  libcusparseLt.so.0.7.1.0
```
However it is in `"${cusparselt.lib}/lib"` instead of `"${cusparselt.lib}/lib64"`, not sure if this is relevant

@GaetanLepage do we need to patch something in `cusparselt` (this PR) or it is something to be fixed in torch (PR https://github.com/NixOS/nixpkgs/pull/377785)?
