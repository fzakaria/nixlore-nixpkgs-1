From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Imhex darwin
Date: Sat, 21 Sep 2024 06:27:18 +0000
Message-ID: <330303.rc1769487196@nixpkgs.nixlore.dev>
In-Reply-To: <330303.patch.19c568f3871f@nixpkgs.nixlore.dev>
References: <330303@nixpkgs.nixlore.dev> <330303.patch.19c568f3871f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330303#discussion_r1769487196
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/imhex/package.nix b/pkgs/by-name/im/imhex/package.nix
> @@ -46,20 +59,34 @@ stdenv.mkDerivation rec {
> [...]
> +    (fetchpatch {
> +      url = "https://github.com/WerWolv/ImHex/commit/69624a2661ea44db9fb8b81c3278ef69016ebfcf.patch";
> +      hash = "sha256-LcUCl8Rfz6cbhop2StksuViim2bH4ma3/8tGVKFdAgg=";
> +    })
>    ];
>  
> +  postPatch = lib.optionalString stdenv.isDarwin ''
> +    substituteInPlace cmake/modules/PostprocessBundle.cmake \

Providing context why this is necessary would be helpful too
