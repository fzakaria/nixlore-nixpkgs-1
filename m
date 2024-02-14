From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.jaxlib: fix #282184 and migrate to cuda redist packages
Date: Wed, 14 Feb 2024 21:04:10 +0000
Message-ID: <288857.rc1490066754@nixpkgs.nixlore.dev>
In-Reply-To: <288857.rc1489995479@nixpkgs.nixlore.dev>
References: <288857@nixpkgs.nixlore.dev> <288857.rc1489995479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288857#discussion_r1490066754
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

ahhh tough choices! ok i'll plan on going the `effectiveStdenv` route, if that sounds acceptable to you? we can always remove `backendStdenv` later once the path to doing so is clear
