From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.jaxlib: fix #282184 and migrate to cuda redist packages
Date: Wed, 14 Feb 2024 20:10:01 +0000
Message-ID: <288857.rc1490003016@nixpkgs.nixlore.dev>
In-Reply-To: <288857.rc1489995479@nixpkgs.nixlore.dev>
References: <288857@nixpkgs.nixlore.dev> <288857.rc1489995479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288857#discussion_r1490003016
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jaxlib/default.nix b/pkgs/development/python-modules/jaxlib/default.nix
> @@ -204,40 +213,60 @@ let
> [...]
> -      build:cuda --action_env TF_CUDA_COMPUTE_CAPABILITIES="${builtins.concatStringsSep "," cudaFlags.realArches}"
> -    '' + ''
> -      CFG
> -    '';
> +      # TODO: test whether we still need this
> +      ''
> +        mkdir dummy-ldconfig
> +        echo "#!${backendStdenv.shell}" > dummy-ldconfig/ldconfig

1. > assuming that this ought to be backendStdenv.shell instead of stdenv.shell

   in principle, this shouldn't matter, I think they refer to the same shell in practice
2. > There are also a number of other instances where stdenv is used in the derivation

   ...would be nice to be consistent, e.g. the way our opencv derivation does it (defines the `effectiveStdenv`, and hides the old `stdenv` with the new `throw` definition)
3. ...but would also be nice to kill the `backendStdenv` off
