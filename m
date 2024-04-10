From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] hareHook: init
Date: Wed, 10 Apr 2024 11:15:28 +0000
Message-ID: <295155.rc1559263079@nixpkgs.nixlore.dev>
In-Reply-To: <295155.rc1558842063@nixpkgs.nixlore.dev>
References: <295155@nixpkgs.nixlore.dev> <295155.rc1558842063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295155#discussion_r1559263079
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/haredo/package.nix b/pkgs/by-name/ha/haredo/package.nix
> @@ -26,22 +26,19 @@ stdenv.mkDerivation (finalAttrs: {
>      scdoc
>    ];
>  
> +  env.PREFIX = builtins.placeholder "out";
> +

It is. After refactoring it for cross-compilation, the boostrap script --- which uses the `PREFIX` env var --- is no longer used.
