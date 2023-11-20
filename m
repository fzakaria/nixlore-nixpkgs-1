From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.torch: choose magma at the expression level
Date: Mon, 20 Nov 2023 22:42:39 +0000
Message-ID: <268746.rc1399836445@nixpkgs.nixlore.dev>
In-Reply-To: <268746.patch.1e33c8819f40@nixpkgs.nixlore.dev>
References: <268746@nixpkgs.nixlore.dev> <268746.patch.1e33c8819f40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268746#discussion_r1399836445
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/magma/generic.nix b/pkgs/development/libraries/science/math/magma/generic.nix
> @@ -25,7 +20,9 @@
>  , magmaRelease
>  , ninja
>  , config
> -, rocmSupport ? config.rocmSupport
> +  # At least one back-end has to be enabled,
> +  # and we can't default to CUDA since it's unfree
> +, rocmSupport ? !cudaSupport

I don't think this is a good idea.
We don't necessarily want ``rocmSupport`` to be true for the default derivation.
Yes, we *can* include rocm support for mostly anything because it's not unfree, but that comes with a huge closure cost and someone using magma for non rocm purposes isn't going to want that.
See my reply on samuela's comment for a better solution.
