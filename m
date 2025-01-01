From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ucc: CUDA fixups
Date: Wed, 01 Jan 2025 20:15:42 +0000
Message-ID: <369956.rc1900455313@nixpkgs.nixlore.dev>
In-Reply-To: <369956.rc1900432782@nixpkgs.nixlore.dev>
References: <369956@nixpkgs.nixlore.dev> <369956.rc1900432782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369956#discussion_r1900455313
X-GitHub-Login: ConnorBaker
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

I also tried exporting it through `LD_LIBRARY_PATH` but was unsuccessful.
I didn’t try modifying Nix’s equivalent `LDFLAGS` variables, would that be worth a try?
Stubs currently aren’t picked up by most hooks because they’re nested inside the `stubs` subdirectory of `lib`. In the work I’ve done out of tree I add symlinks in the stub output’s `lib` directory to the `stubs` subdirectory so they’re properly detected.
