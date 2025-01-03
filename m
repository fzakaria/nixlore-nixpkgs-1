From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ucc: CUDA fixups
Date: Fri, 03 Jan 2025 22:24:12 +0000
Message-ID: <369956.rc1902209988@nixpkgs.nixlore.dev>
In-Reply-To: <369956.rc1900432782@nixpkgs.nixlore.dev>
References: <369956@nixpkgs.nixlore.dev> <369956.rc1900432782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369956#discussion_r1902209988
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

I think not; `env` is like initial values, I think the "builder" program starts in an environment where these are already set: https://github.com/NixOS/nix/blob/442a2623e48357ff72c77bb11cf2cf06d94d2f90/src/libstore/unix/build/local-derivation-goal.cc#L2275

The setup-hooks are run by the "builder", inside the "build", and they normally use `addXXXX` in the expectation that there will be more hooks modifying the same variables before or after?
