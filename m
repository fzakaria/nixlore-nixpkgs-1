From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.jaxlib: fix #282184 and migrate to cuda redist packages
Date: Mon, 19 Feb 2024 01:09:56 +0000
Message-ID: <288857.rc1493903393@nixpkgs.nixlore.dev>
In-Reply-To: <288857.rc1493852966@nixpkgs.nixlore.dev>
References: <288857@nixpkgs.nixlore.dev> <288857.rc1493852966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288857#discussion_r1493903393
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jaxlib/default.nix b/pkgs/development/python-modules/jaxlib/default.nix
> @@ -204,50 +269,80 @@ let
> [...]
> -      build --action_env TF_CUDA_VERSION="${lib.versions.majorMinor cudatoolkit.version}"
> -      build --action_env TF_CUDNN_VERSION="${lib.versions.major cudnn.version}"
> -      build:cuda --action_env TF_CUDA_COMPUTE_CAPABILITIES="${builtins.concatStringsSep "," cudaFlags.realArches}"
> -    '' + ''
> -      CFG
> -    '';
> +    preConfigure =
> +      # Dummy ldconfig to work around "Can't open cache file /nix/store/cyrrf49i2hm1w7vn2j945ic3rrzgxbqs-glibc-2.38-44/etc/ld.so.cache" error

i opted for `/nix/store/<hash>-...` to save a few electrons in 833baeb. lmk if that works for you!
