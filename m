From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prepend `vimplugin` to neovim plugins name based on lua
Date: Fri, 26 Apr 2024 12:05:27 +0000
Message-ID: <303200.rc1580933538@nixpkgs.nixlore.dev>
In-Reply-To: <303200.patch.d9cf4223eb68@nixpkgs.nixlore.dev>
References: <303200@nixpkgs.nixlore.dev> <303200.patch.d9cf4223eb68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303200#discussion_r1580933538
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/vim-utils.nix b/pkgs/applications/editors/vim/plugins/vim-utils.nix
> @@ -415,6 +415,7 @@ rec {
>  
>    toVimPlugin = drv:
>      drv.overrideAttrs(oldAttrs: {
> +      name = "vimplugin-${oldAttrs.name}";

Just accidentally noticed that all treesitter grammars are prefixed with `vimplugin` twice.

https://github.com/NixOS/nixpkgs/blob/7ac1647abc383ad3d6c59cfb57519294d5809143/pkgs/applications/editors/neovim/utils.nix#L221

@teto
