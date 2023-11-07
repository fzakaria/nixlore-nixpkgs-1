From: "Silverdev2482" <Silverdev2482@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Factorio: Add Hugepages support
Date: Tue, 07 Nov 2023 02:39:30 +0000
Message-ID: <265887.rc1384284424@nixpkgs.nixlore.dev>
In-Reply-To: <265887.rc1384096229@nixpkgs.nixlore.dev>
References: <265887@nixpkgs.nixlore.dev> <265887.rc1384096229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265887#discussion_r1384284424
X-GitHub-Login: Silverdev2482
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/factorio/default.nix b/pkgs/games/factorio/default.nix
> @@ -225,9 +227,19 @@ let
>          wayland
>        ];
>  
> +      optimizationArgs =  ''
> +        --prefix LD_PRELOAD : ${mimalloc}/lib/libmimalloc.so       \

Not too much, as people don't know about it and others wouldn't want to launch their game via shell script.
