From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.cuda_gdb: fix libexpat.so.1 on aarch64
Date: Thu, 18 Jul 2024 12:02:12 +0000
Message-ID: <326247.rc1682719129@nixpkgs.nixlore.dev>
In-Reply-To: <326247.rc1673421692@nixpkgs.nixlore.dev>
References: <326247@nixpkgs.nixlore.dev> <326247.rc1673421692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326247#discussion_r1682719129
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/cuda/overrides.nix b/pkgs/development/cuda-modules/cuda/overrides.nix
> @@ -156,13 +156,17 @@ filterAndCreateOverrides {
> [...]
>      prevAttrs: {
>        buildInputs =
>          prevAttrs.buildInputs
>          # x86_64 only needs gmp from 12.0 and on
> -        ++ lib.lists.optionals (cudaAtLeast "12.0") [ gmp ];
> +        ++ lib.lists.optionals (cudaAtLeast "12.0") [ gmp ]
> +        # aarch64,sbsa needs expat
> +        ++ lib.lists.optionals (stdenv.hostPlatform.isAarch64) [ expat ];

Might as well ask for `hostPlatform` from `callPackage` but this looks good as is, thanks
