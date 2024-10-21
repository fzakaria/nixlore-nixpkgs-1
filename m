From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs/vim.section.md: Add note about nvimRequireCheck
Date: Mon, 21 Oct 2024 21:10:13 +0000
Message-ID: <349864.rc1809541524@nixpkgs.nixlore.dev>
In-Reply-To: <349864.rc1809539724@nixpkgs.nixlore.dev>
References: <349864@nixpkgs.nixlore.dev> <349864.rc1809539724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349864#discussion_r1809541524
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/vim.section.md b/doc/languages-frameworks/vim.section.md
> @@ -232,6 +232,19 @@ To add a new plugin, run `nix-shell -p vimPluginsUpdater --run 'vim-plugins-upda
> [...]
> +
> +A good way to identify required dependencies, and prevent surprise breaking changes, is by running Neovim and requiring the plugin to watch for runtime errors.
> +
> +This is easily achieved through `nvimRequireCheck` in the [overrides.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/vim/plugins/overrides.nix).
> +
> +```nix
> +  gitsigns-nvim = super.gitsigns-nvim.overrideAttrs {
> +    dependencies = with self; [ plenary-nvim ];

Ah, good idea. Just copy and pasted one of the definitions without much thought.
