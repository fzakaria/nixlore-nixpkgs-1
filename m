From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] treewide/nixos: remove `with lib;` part 1
Date: Thu, 29 Aug 2024 21:45:49 +0000
Message-ID: <335603.rc1737246356@nixpkgs.nixlore.dev>
In-Reply-To: <335603.rc1735525223@nixpkgs.nixlore.dev>
References: <335603@nixpkgs.nixlore.dev> <335603.rc1735525223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335603#discussion_r1737246356
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/terminfo.nix b/nixos/modules/config/terminfo.nix
> @@ -28,10 +25,10 @@ with lib;
>    config = {
>  
>      # can be generated with:
> -    # attrNames (filterAttrs
> -    #  (_: drv: (builtins.tryEval (isDerivation drv && drv ? terminfo)).value)
> +    # lib.attrNames (lib.filterAttrs
> +    #  (_: drv: (builtins.tryEval (lib.isDerivation drv && drv ? terminfo)).value)

Looks good to me 🤳🏻
