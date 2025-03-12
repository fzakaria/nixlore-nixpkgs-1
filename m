From: "kuruczgy" <kuruczgy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex: fix tests + minimize set of cloned submodules
Date: Wed, 12 Mar 2025 16:35:43 +0000
Message-ID: <374694.rc1991885626@nixpkgs.nixlore.dev>
In-Reply-To: <374694.rc1990314179@nixpkgs.nixlore.dev>
References: <374694@nixpkgs.nixlore.dev> <374694.rc1990314179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374694#discussion_r1991885626
X-GitHub-Login: kuruczgy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/fex/package.nix b/pkgs/by-name/fe/fex/package.nix
> @@ -36,25 +63,55 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: rec {
>          libclang
>        ]
>      ))
> -  ];
> +  ] ++ lib.optionals finalAttrs.doCheck [ nasm ];

> Why not putting this in nativeCheckInputs instead?

I did not use it because I did not know it existed :) Fixed.

> I assumed it was because nasm would be a build-phase dependency instead of a check-phase dependency.

I checked, it has nothing to do with the check phase, it is the exact same `++ optionals doCheck [ ... ]` logic that I was using here: https://github.com/NixOS/nixpkgs/blob/886b3f8376c8383dae7f0a6e9d155dbdec312266/pkgs/stdenv/generic/make-derivation.nix#L338
