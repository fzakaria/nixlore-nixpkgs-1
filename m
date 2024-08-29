From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] treewide/nixos: remove `with lib;` part 4
Date: Thu, 29 Aug 2024 23:06:44 +0000
Message-ID: <335631.rc1737432522@nixpkgs.nixlore.dev>
In-Reply-To: <335631.rc1735332242@nixpkgs.nixlore.dev>
References: <335631@nixpkgs.nixlore.dev> <335631.rc1735332242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335631#discussion_r1737432522
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/tmp.nix b/nixos/modules/system/boot/tmp.nix
> @@ -1,38 +1,35 @@
> [...]
>            Whether to delete all files in {file}`/tmp` during boot.
>          '';
>        };
>  
> -      tmpfsSize = mkOption {
> -        type = types.oneOf [ types.str types.types.ints.positive ];
> +      tmpfsSize = lib.mkOption {
> +        type = lib.types.oneOf [ lib.types.str lib.types.types.ints.positive ];

changed to `lib.types.ints.positive`
