From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.jaxlib: fix #282184 and migrate to cuda redist packages
Date: Sat, 17 Feb 2024 02:14:38 +0000
Message-ID: <288857.rc1493130116@nixpkgs.nixlore.dev>
In-Reply-To: <288857.rc1489995479@nixpkgs.nixlore.dev>
References: <288857@nixpkgs.nixlore.dev> <288857.rc1489995479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288857#discussion_r1493130116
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

done in https://github.com/NixOS/nixpkgs/pull/288857/commits/c0e2764852da93be1ee5b6f1d199bcced94385c2
