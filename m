From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prepend `vimplugin` to neovim plugins name based on lua
Date: Fri, 26 Apr 2024 12:20:05 +0000
Message-ID: <303200.rc1580949214@nixpkgs.nixlore.dev>
In-Reply-To: <303200.rc1580933538@nixpkgs.nixlore.dev>
References: <303200@nixpkgs.nixlore.dev> <303200.rc1580933538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303200#discussion_r1580949214
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/vim-utils.nix b/pkgs/applications/editors/vim/plugins/vim-utils.nix
> @@ -415,6 +415,7 @@ rec {
>  
>    toVimPlugin = drv:
>      drv.overrideAttrs(oldAttrs: {
> +      name = "vimplugin-${oldAttrs.name}";

nvim-treesitter's `main` branch longer be ships with queries bundled (you'll have to install them with `:TSInstall`).
So we might have to rethink how we package tree-sitter grammars anyway (maybe not as part of nvim-treesitter anymore?)

I've been working on [packaging the tree-sitter parsers (bundled with queries) as luarocks packages](https://luarocks.org/search?q=tree-sitter+) so that plugins can declare them as dependencies.
Maybe we can reuse those once nvim-treesitter releases version 1.0.0.
