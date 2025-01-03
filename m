From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ucc: CUDA fixups
Date: Fri, 03 Jan 2025 22:42:05 +0000
Message-ID: <369956.rc1902217902@nixpkgs.nixlore.dev>
In-Reply-To: <369956.patch.7844184e59cc@nixpkgs.nixlore.dev>
References: <369956@nixpkgs.nixlore.dev> <369956.patch.7844184e59cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369956#discussion_r1902217902
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/uc/ucc/package.nix b/pkgs/by-name/uc/ucc/package.nix
> @@ -32,44 +56,58 @@ stdenv.mkDerivation rec {
> [...]
> -      ./autogen.sh
> -    ''
> -    + lib.optionalString enableCuda ''
> -      configureFlagsArray+=( "--with-nvcc-gencode=${builtins.concatStringsSep " " cudaPackages.cudaFlags.gencode}" )
> -    '';
> +  # NOTE: With `__structuredAttrs` enabled, `LDFLAGS` must be set under `env` so it is assured to be a string;
> +  # otherwise, we might have forgotten to convert it to a string and Nix would make LDFLAGS a shell variable
> +  # referring to an array!

Oh... yes, all of LDFLAGS, NIX_LDFLAGS, and NIX_LDFLAGS_COMPILE as used as env variables, there's no obvious nail we can throw `concatTo` at
