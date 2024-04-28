From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovimUtils.grammarToPlugin: remove vimplugin prefix
Date: Sun, 28 Apr 2024 15:19:39 +0000
Message-ID: <307167.rc1582200384@nixpkgs.nixlore.dev>
In-Reply-To: <307167@nixpkgs.nixlore.dev>
References: <307167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307167#discussion_r1582200384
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

I am not sure about that. It's not a huge problem if the prefix is added several time IMO, aka we can catch it like you did.
And if we really wanted to make the name idempotent, it would be best to check if it's a vimplugin already via passthru.vimPlugin.
