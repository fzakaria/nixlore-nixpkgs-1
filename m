From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] treewide/nixos: remove `with lib;` part 1
Date: Thu, 29 Aug 2024 03:40:08 +0000
Message-ID: <335603.rc1735526084@nixpkgs.nixlore.dev>
In-Reply-To: <335603.patch.0dac464dc878@nixpkgs.nixlore.dev>
References: <335603@nixpkgs.nixlore.dev> <335603.patch.0dac464dc878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335603#discussion_r1735526084
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/device-tree.nix b/nixos/modules/hardware/device-tree.nix
> @@ -65,23 +62,23 @@ let
> [...]
> +  filterDTBs = src: if cfg.lib.filter == null
>      then src
>      else
>        pkgs.runCommand "dtbs-filtered" {} ''
>          mkdir -p $out
>          cd ${src}
> -        find . -type f -name '${cfg.filter}' -print0 \
> +        find . -type f -name '${cfg.lib.filter}' -print0 \

revert
