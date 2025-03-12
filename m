From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex: fix tests + minimize set of cloned submodules
Date: Wed, 12 Mar 2025 22:23:38 +0000
Message-ID: <374694.rc1992377862@nixpkgs.nixlore.dev>
In-Reply-To: <374694.rc1990314179@nixpkgs.nixlore.dev>
References: <374694@nixpkgs.nixlore.dev> <374694.rc1990314179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374694#discussion_r1992377862
X-GitHub-Login: GaetanLepage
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

Ok, thanks for clarifying :)
