From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovimUtils.grammarToPlugin: remove vimplugin prefix
Date: Wed, 01 May 2024 12:35:50 +0000
Message-ID: <307167.rc1586251357@nixpkgs.nixlore.dev>
In-Reply-To: <307167.rc1582200384@nixpkgs.nixlore.dev>
References: <307167@nixpkgs.nixlore.dev> <307167.rc1582200384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307167#discussion_r1586251357
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/vim-utils.nix b/pkgs/applications/editors/vim/plugins/vim-utils.nix
> @@ -415,7 +415,10 @@ rec {
>  
>    toVimPlugin = drv:
>      drv.overrideAttrs(oldAttrs: {
> -      name = "vimplugin-${oldAttrs.name}";
> +      name =
> +        if lib.strings.hasPrefix "vimplugin" oldAttrs.name
> +        then oldAttrs.name
> +        else "vimplugin-${oldAttrs.name}";

ty. Sry forgot to merge :)
