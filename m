From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.jaxlib: fix #282184 and migrate to cuda redist packages
Date: Sun, 18 Feb 2024 21:44:10 +0000
Message-ID: <288857.rc1493852966@nixpkgs.nixlore.dev>
In-Reply-To: <288857.patch.1e239b3ae211@nixpkgs.nixlore.dev>
References: <288857@nixpkgs.nixlore.dev> <288857.patch.1e239b3ae211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288857#discussion_r1493852966
X-GitHub-Login: SomeoneSerge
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

Replace the hash with `eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee`
