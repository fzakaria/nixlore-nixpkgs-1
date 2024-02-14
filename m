From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.jaxlib: fix #282184 and migrate to cuda redist packages
Date: Wed, 14 Feb 2024 20:02:27 +0000
Message-ID: <288857.rc1489995479@nixpkgs.nixlore.dev>
In-Reply-To: <288857.patch.1e239b3ae211@nixpkgs.nixlore.dev>
References: <288857@nixpkgs.nixlore.dev> <288857.patch.1e239b3ae211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288857#discussion_r1489995479
X-GitHub-Login: samuela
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

@SomeoneSerge I'm assuming that this ought to be `backendStdenv.shell` instead of `stdenv.shell` but I'm not really sure. There are also a number of other instances where `stdenv` is used in the derivation... not sure which of those, if any, we should switch over?
