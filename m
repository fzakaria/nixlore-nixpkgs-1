From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex: fix tests + minimize set of cloned submodules
Date: Wed, 12 Mar 2025 07:37:19 +0000
Message-ID: <374694.rc1990840058@nixpkgs.nixlore.dev>
In-Reply-To: <374694.rc1990314179@nixpkgs.nixlore.dev>
References: <374694@nixpkgs.nixlore.dev> <374694.rc1990314179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374694#discussion_r1990840058
X-GitHub-Login: andre4ik3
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

I assumed it was because `nasm` would be a build-phase dependency instead of a check-phase dependency. But after testing compilation (both with `doCheck` enabled and disabled, on 4k and 16k pagesize kernels), it looks like it works both ways.

```suggestion
  ];
```
