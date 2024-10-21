From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs/vim.section.md: Add note about nvimRequireCheck
Date: Mon, 21 Oct 2024 21:13:09 +0000
Message-ID: <349864.rc1809545215@nixpkgs.nixlore.dev>
In-Reply-To: <349864.patch.5eb7e62f9b03@nixpkgs.nixlore.dev>
References: <349864@nixpkgs.nixlore.dev> <349864.patch.5eb7e62f9b03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349864#discussion_r1809545215
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/vim.section.md b/doc/languages-frameworks/vim.section.md
> @@ -232,6 +232,19 @@ To add a new plugin, run `nix-shell -p vimPluginsUpdater --run 'vim-plugins-upda
>  
>  Finally, there are some plugins that are also packaged in nodePackages because they have Javascript-related build steps, such as running webpack. Those plugins are not listed in `vim-plugin-names` or managed by `vimPluginsUpdater` at all, and are included separately in `overrides.nix`. Currently, all these plugins are related to the `coc.nvim` ecosystem of the Language Server Protocol integration with Vim/Neovim.
>  
> +### Testing Neovim plugins {#testing-neovim-plugins}
> +
> +A good way to identify required dependencies, and prevent surprise breaking changes, is by running Neovim and requiring the plugin to watch for runtime errors.

this is too vague, it mostly finds out lua dependencies (which sometimes fail when they can't find a runtime executable but that's more rare).
I would prefer something like
`"nvimRequireCheck=MODULE" is a simple test which checks if neovim can requires the lua module "MODULE" without errors. This is often enough to catch missing dependencies.`
