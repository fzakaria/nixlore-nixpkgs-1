From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ucc: CUDA fixups
Date: Fri, 03 Jan 2025 21:57:16 +0000
Message-ID: <369956.rc1902197375@nixpkgs.nixlore.dev>
In-Reply-To: <369956.rc1900432782@nixpkgs.nixlore.dev>
References: <369956@nixpkgs.nixlore.dev> <369956.rc1900432782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369956#discussion_r1902197375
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

I don't have an answer for 1) :(

For 2), I did it because I was unsure of whether setting `env.LDFLAGS` would clobber environment variables modified by setup hooks. Hopefully if there are any that touch it or use it, they're smart enough to not destroy original values.
