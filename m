From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.tinygrad: 0.9.0 -> 0.9.2
Date: Wed, 18 Sep 2024 18:14:34 +0000
Message-ID: <342231.rc1765503285@nixpkgs.nixlore.dev>
In-Reply-To: <342231.patch.764302271504@nixpkgs.nixlore.dev>
References: <342231@nixpkgs.nixlore.dev> <342231.patch.764302271504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342231#discussion_r1765503285
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tinygrad/default.nix b/pkgs/development/python-modules/tinygrad/default.nix
> @@ -62,29 +67,20 @@ buildPythonPackage rec {
>        substituteInPlace tinygrad/runtime/autogen/opencl.py \
>          --replace-fail "ctypes.util.find_library('OpenCL')" "'${ocl-icd}/lib/libOpenCL.so'"
>      ''
> -    # hipGetDevicePropertiesR0600 is a symbol from rocm-6. We are currently at rocm-5.
> -    # We are not sure that this works. Remove when rocm gets updated to version 6.
>      + lib.optionalString rocmSupport ''
> -      substituteInPlace extra/hip_gpu_driver/hip_ioctl.py \
> -        --replace-fail "processor = platform.processor()" "processor = ${stdenv.hostPlatform.linuxArch}"

Was this also related to rocm6 or why are we removing this?
