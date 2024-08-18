From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins: introduce passthru.initLua for some plugins
Date: Sun, 18 Aug 2024 22:16:04 +0000
Message-ID: <334913.rc1721074657@nixpkgs.nixlore.dev>
In-Reply-To: <334913.patch.22213386644f@nixpkgs.nixlore.dev>
References: <334913@nixpkgs.nixlore.dev> <334913.patch.22213386644f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334913#discussion_r1721074657
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/vim.section.md b/doc/languages-frameworks/vim.section.md
> @@ -232,6 +232,14 @@ To add a new plugin, run `nix-shell -p vimPluginsUpdater --run 'vim-plugins-upda
> [...]
>  Finally, there are some plugins that are also packaged in nodePackages because they have Javascript-related build steps, such as running webpack. Those plugins are not listed in `vim-plugin-names` or managed by `vimPluginsUpdater` at all, and are included separately in `overrides.nix`. Currently, all these plugins are related to the `coc.nvim` ecosystem of the Language Server Protocol integration with Vim/Neovim.
>  
> +### Plugin optional configuration {#vim-plugin-required-snippet}
> +
> +Some plugins require specific configuration to work. We choose not to
> +patch those plugins but expose the necessary configuration under
> +`PLUGIN.passthru.initLua` for neovim plugins. For instance, the `unicode-vim`
> +needs the path towards a unicode database so we expose the following snippet `vim.g.Unicode_data_directory="${self.unicode-vim}/autoload/unicode"` under `vimPlugins.unicode-vim.passthru.initLua`.

```suggestion
`PLUGIN.passthru.initLua` for neovim plugins. For instance, the `unicode-vim` plugin
needs the path towards a unicode database so we expose the following snippet `vim.g.Unicode_data_directory="${self.unicode-vim}/autoload/unicode"` under `vimPlugins.unicode-vim.passthru.initLua`.
```

Or

```suggestion
`PLUGIN.passthru.initLua` for neovim plugins. For instance, `unicode-vim`
needs the path towards a unicode database so we expose the following snippet `vim.g.Unicode_data_directory="${self.unicode-vim}/autoload/unicode"` under `vimPlugins.unicode-vim.passthru.initLua`.
```
