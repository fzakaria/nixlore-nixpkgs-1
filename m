From: "wozeparrot" <wozeparrot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.tinygrad: 0.9.0 -> 0.9.2
Date: Tue, 17 Sep 2024 14:43:06 +0000
Message-ID: <342231.rc1763380092@nixpkgs.nixlore.dev>
In-Reply-To: <342231.patch.764302271504@nixpkgs.nixlore.dev>
References: <342231@nixpkgs.nixlore.dev> <342231.patch.764302271504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342231#discussion_r1763380092
X-GitHub-Login: wozeparrot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tinygrad/default.nix b/pkgs/development/python-modules/tinygrad/default.nix
> @@ -62,29 +60,16 @@ buildPythonPackage rec {
> [...]
> -    # hipGetDevicePropertiesR0600 is a symbol from rocm-6. We are currently at rocm-5.
> -    # We are not sure that this works. Remove when rocm gets updated to version 6.
>      + lib.optionalString rocmSupport ''
> -      substituteInPlace extra/hip_gpu_driver/hip_ioctl.py \
> -        --replace-fail "processor = platform.processor()" "processor = ${stdenv.hostPlatform.linuxArch}"
> -      substituteInPlace tinygrad/runtime/autogen/hip.py \
> -        --replace-fail "/opt/rocm/lib/libamdhip64.so" "${rocmPackages.clr}/lib/libamdhip64.so" \
> -        --replace-fail "/opt/rocm/lib/libhiprtc.so" "${rocmPackages.clr}/lib/libhiprtc.so" \

We probably want to keep this patch so that the hip backend can be used
