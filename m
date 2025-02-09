From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPluginsUpdater: rewrite to use nupd
Date: Sun, 09 Feb 2025 18:41:27 +0000
Message-ID: <380691.rc1948167338@nixpkgs.nixlore.dev>
In-Reply-To: <380691.patch.675470ee833b@nixpkgs.nixlore.dev>
References: <380691@nixpkgs.nixlore.dev> <380691.patch.675470ee833b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380691#discussion_r1948167338
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/vim.section.md b/doc/languages-frameworks/vim.section.md
> @@ -153,55 +170,63 @@ Some plugins require overrides in order to function properly. Overrides are plac
> [...]
> -## How to maintain an out-of-tree overlay of vim plugins ? {#vim-out-of-tree-overlays}
> -
> -You can use the updater script to generate basic packages out of a custom vim
> -plugin list:
> -
> -```
> -nix-shell -p vimPluginsUpdater --run vim-plugins-updater -i vim-plugin-names -o generated.nix --no-commit
> +nix-shell -p vimPluginsUpdater --run 'vim-plugins-updater update "https://github.com/folke/lazy.nvim"'

Does this no longer support by plugin name? Seems more appropriate than having to enter an entire url everytime

ie: 
`vim-plugins-updater update lazy-nvim`
