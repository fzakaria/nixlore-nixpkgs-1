From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] magma: fix test libs with static builds; fix 2.6.x build error
Date: Sat, 16 Mar 2024 00:23:44 +0000
Message-ID: <296249.rc1526989902@nixpkgs.nixlore.dev>
In-Reply-To: <296249.rc1526987029@nixpkgs.nixlore.dev>
References: <296249@nixpkgs.nixlore.dev> <296249.rc1526987029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296249#discussion_r1526989902
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/magma/generic.nix b/pkgs/development/libraries/science/math/magma/generic.nix
> @@ -8,18 +8,17 @@
> [...]
>  , gpuTargets ? [ ] # Non-CUDA targets, that is HIP
>  , rocmPackages
>  , lapack
>  , lib
>  , libpthreadstubs
>  , magmaRelease
>  , ninja
> +, pkgs

I'd prefer to instead conditionally access it instead. It might just be scar tissue from the frequent problem I ran into under cross compilation where `callPackage` would error if an argument wasn't available, even though it was unused.

Thoughts?
