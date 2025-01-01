From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ucc: CUDA fixups
Date: Wed, 01 Jan 2025 21:02:19 +0000
Message-ID: <369956.rc1900460727@nixpkgs.nixlore.dev>
In-Reply-To: <369956.rc1900432782@nixpkgs.nixlore.dev>
References: <369956@nixpkgs.nixlore.dev> <369956.rc1900432782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369956#discussion_r1900460727
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/uc/ucc/package.nix b/pkgs/by-name/uc/ucc/package.nix
> @@ -33,43 +56,55 @@ stdenv.mkDerivation rec {
> [...]
> +      cuda_nvml_dev
> +      nccl
>      ];
>  
>    preConfigure =
> +    # Fake libnvidia-ml.so (the real one is deployed impurely)
> +    optionalString enableCuda ''
> +      addToSearchPath LDFLAGS "-L${getLib cuda_nvml_dev}/lib/stubs"

> I also tried exporting it through LD_LIBRARY_PATH but was unsuccessful.

That's different, that would need to be set at runtime. Like what we sometimes do with `makeWrapper`. `NIX_LDFLAGS_COMPILE` (Hmm I also see mentions of just `NIX_LDFLAGS` in the repo, which I didn't know exists) is essentially equivalent to `LDFLAGS` but I think it's translated into cli flags by the wrapper. So the 2 questions I have here are:

1. How do we choose between `{,NIX_}LDFLAGS{,_COMPILE}`
2. Why `addToSearchPath` instead of the initial value in `env` attributes
