From: "yeongrokgim" <yeongrokgim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.cuda_gdb: fix libexpat.so.1 on aarch64
Date: Thu, 11 Jul 2024 05:31:41 +0000
Message-ID: <326247.rc1673421692@nixpkgs.nixlore.dev>
In-Reply-To: <326247.patch.49ec969b5be1@nixpkgs.nixlore.dev>
References: <326247@nixpkgs.nixlore.dev> <326247.patch.49ec969b5be1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326247#discussion_r1673421692
X-GitHub-Login: yeongrokgim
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

Dear reviewers and maintainers, please review and edit this part as needed.

I'm not quite sure about using `stdenv` in here. Probably there could be better implementation without `stdenv`.
