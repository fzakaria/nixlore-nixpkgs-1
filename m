From: "breakds" <breakds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `jaxlibWithCuda` on 23.11 does not use CUDA
Date: Wed, 24 Jan 2024 06:52:29 +0000
Message-ID: <282184.c1907476389@nixpkgs.nixlore.dev>
In-Reply-To: <282184@nixpkgs.nixlore.dev>
References: <282184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282184#issuecomment-1907476389
X-GitHub-Login: breakds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> OOC how did you come to conclude that libcudart.so. is the failing lookup? It's a perfectly sensible conclusion since just about every CUDA package ever has to load it, but just curious re your methodology.

Ah sorry I should have provided more information here. So my journey starts with the error:
```
external/tsl/tsl/cuda/cudart_stub.cc:32] Could not find cuda drivers on your machine, GPU will not be used.
```
and this quickly leads to the code in tensorflow: https://github.com/tensorflow/tensorflow/blob/master/third_party/xla/third_party/tsl/tsl/cuda/cudart_stub.cc#L32

This means that the call to `tsl::internal::DsoLoader::GetCudaRuntimeDsoHandle` failed. This particular function can be found at [here](https://github.com/tensorflow/tensorflow/blob/master/third_party/xla/third_party/tsl/tsl/platform/default/dso_loader.cc#L91), which is essentially `GetDsoHandle("cudart", GetCudaRtVersion())`.

The function `GetDsoHandle` is [in the same file](https://github.com/tensorflow/tensorflow/blob/master/third_party/xla/third_party/tsl/tsl/platform/default/dso_loader.cc#L52), which is basically a call to `tsl::internal::LoadDynamicLibrary(filename.c_str(), &dso_handle);`, which in turn is just a call to `dlopen` of the `filename` here.

Reading the above functions, we can see that the offending filename is in the format of `libcudart.so.<version>`. I could not figure out the `version` because it is actually defined [here](https://github.com/tensorflow/tensorflow/blob/master/third_party/xla/third_party/tsl/tsl/platform/default/dso_loader.cc#L42), which is in turn injected from [bazel config](https://github.com/tensorflow/tensorflow/blob/master/third_party/xla/third_party/tsl/third_party/gpus/cuda_configure.bzl#L731). Because I had the impression that I was using `11.8`, so I believe the version here is `11.0`.

This turned out to be wrong, see below.

> Hmm, ok this is where LD_DEBUG=libs output ought to point the way. But looking through the logs you posted earlier it, I'm not able to find the string libcudart anywhere... Would you mind posting the LD_DEBUG=libs logs for the jaxlib-bin version?

Thanks a lot for the suggestion! I tried the following
```consile
$ LD_DEBUG=libs python -c "import jaxlib.xla_extension" 2> ~/tmp/debug_libs_jaxlib.txt
```
Which produces log:

[debug_libs_jaxlib.txt](https://github.com/NixOS/nixpkgs/files/14034043/debug_libs_jaxlib.txt)

Turns out that it is actually looking for `libcudart`. However, it is looking for `libcudart.so.12`! Below are the selected part of the above log:
```
    999370:	find library=libcudart.so.12 [0]; searching
    999370:	 search path=/run/opengl-driver/lib:/run/opengl-driver-32/lib		(LD_LIBRARY_PATH)
    999370:	  trying file=/run/opengl-driver/lib/libcudart.so.12
    999370:	  trying file=/run/opengl-driver-32/lib/libcudart.so.12
    999370:	 search path=/run/opengl-driver/lib		(LD_LIBRARY_PATH)
    999370:	  trying file=/run/opengl-driver/lib/libcudart.so.12
    999370:	 search path=/nix/store/4zp05qkzh9s3c3k7pp9d36vhiz3x8h9l-gcc-13.2.0-lib/lib:/nix/store/3dimjffv8pn3sk48ngd4adz17agpfb4y-gcc-13.2.0-libgcc/lib:/nix/store/1fg4mqmsk3rfqa8psqc41qwlkk3r652z-cudatoolkit-11.8.0/lib:/nix/store/mdgi51z42vymqyck7m324hr876hw5ara-cudatoolkit-11.8.0-lib/lib:/nix/store/irsvvw6s40m6p5w491hha1nc5pji79i9-cudnn-8.9.7.29/lib		(RUNPATH from file /nix/store/asiphbpiy2gmidfm3xbwcikayhs66289-python3-3.11.7/bin/python)
    999370:	  trying file=/nix/store/4zp05qkzh9s3c3k7pp9d36vhiz3x8h9l-gcc-13.2.0-lib/lib/libcudart.so.12
    999370:	  trying file=/nix/store/3dimjffv8pn3sk48ngd4adz17agpfb4y-gcc-13.2.0-libgcc/lib/libcudart.so.12
    999370:	  trying file=/nix/store/1fg4mqmsk3rfqa8psqc41qwlkk3r652z-cudatoolkit-11.8.0/lib/libcudart.so.12
    999370:	  trying file=/nix/store/mdgi51z42vymqyck7m324hr876hw5ara-cudatoolkit-11.8.0-lib/lib/libcudart.so.12
    999370:	  trying file=/nix/store/irsvvw6s40m6p5w491hha1nc5pji79i9-cudnn-8.9.7.29/lib/libcudart.so.12
```
I then went back to check for the `jaxlib/bin.nix`: https://github.com/NixOS/nixpkgs/blob/nixos-23.11/pkgs/development/python-modules/jaxlib/bin.nix#L134, and apparently it is downloading the prebuilt binary that is tagged with `cuda12`. Note that `cudaPackagesGoogle` points to Cuda 11.8.

I might be wrong, but is prebuilt binary tagged with `cuda12` supposed to work with CUDA 11 as well? The `dlopen` logic that finds and loads the `.so` files definitely is not compatible with CUDA 11.
