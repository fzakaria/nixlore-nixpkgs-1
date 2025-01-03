From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ucc: CUDA fixups
Date: Fri, 03 Jan 2025 22:27:50 +0000
Message-ID: <369956.rc1902211751@nixpkgs.nixlore.dev>
In-Reply-To: <369956.rc1900432782@nixpkgs.nixlore.dev>
References: <369956@nixpkgs.nixlore.dev> <369956.rc1900432782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369956#discussion_r1902211751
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

Ah, I think I understand now!

As a secondary concern, are there setup hooks which don't use the `add*` family of bash functions? They could do bad things to environment variables which already have values.
