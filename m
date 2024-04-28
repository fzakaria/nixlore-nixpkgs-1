From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovimUtils.grammarToPlugin: remove vimplugin prefix
Date: Sun, 28 Apr 2024 19:39:39 +0000
Message-ID: <307167.rc1582337127@nixpkgs.nixlore.dev>
In-Reply-To: <307167.rc1582200384@nixpkgs.nixlore.dev>
References: <307167@nixpkgs.nixlore.dev> <307167.rc1582200384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307167#discussion_r1582337127
X-GitHub-Login: PerchunPak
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

I caught it only because I use [nix-output-monitor](https://github.com/maralorn/nix-output-monitor?tab=readme-ov-file#nix-output-monitor), otherwise I would never notice it.

Anyway, dropped https://github.com/NixOS/nixpkgs/pull/307167/commits/302fe727cf46ff349ee9328414741f187a5d3769
