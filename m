From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] neovimUtils.wrapNeovimUnstable: support vim.o.exrc
Date: Fri, 23 May 2025 20:53:21 +0000
Message-ID: <395991.rc2105404421@nixpkgs.nixlore.dev>
In-Reply-To: <395991.rc2104336386@nixpkgs.nixlore.dev>
References: <395991@nixpkgs.nixlore.dev> <395991.rc2104336386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395991#discussion_r2105404421
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/neovim.section.md b/doc/languages-frameworks/neovim.section.md
> @@ -59,7 +59,7 @@ For instance, `sqlite-lua` needs `g:sqlite_clib_path` to be set to work. Nixpkgs
>  - `neovimRcContent`: Extra vimL code sourced by the generated `init.lua`.
>  - `wrapperArgs`: Extra arguments forwarded to the `makeWrapper` call.
>  - `wrapRc`: Nix, not being able to write in your `$HOME`, loads the
> -  generated Neovim configuration via its  `-u` argument, i.e. : `-u /nix/store/...generatedInit.lua`. This has side effects like preventing Neovim from reading your config in `$XDG_CONFIG_HOME` (see bullet 7 of [`:help startup`](https://neovim.io/doc/user/starting.html#_initialization) in Neovim). Disable it if you want to generate your own wrapper. You can still reuse while reusing the logic of the nixpkgs wrapper and access the generated config via `neovim.passthru.initRc`.
> +  generated Neovim configuration via the `$VIMINIT` environment variable, i.e. : `export VIMINIT='lua dofile("/nix/store/…-init.lua")'`. This has side effects like preventing Neovim from sourcing your `init.lua` in `$XDG_CONFIG_HOME/nvim` (see bullet 7 of [`:help startup`](https://neovim.io/doc/user/starting.html#_initialization) in Neovim). Disable it if you want to generate your own wrapper. You can still reuse while reusing the logic of the nixpkgs wrapper and access the generated config via `neovim.passthru.initRc`.

you misunderstand

The contents of passthru.initRc

both contain vimscript

for a moment, I thought wrapNeovimUnstable output lua via that value and wrapNeovim output vimscript, but this is not true, both output vimscript (I did not change that, only the description in the help)

I am aware that both wrap neovim, that wasn't what was being said.

Regardless, I fixed the confusing sentence by informing the user of what the value would actually contain.

I am kinda hoping at this point to be done with this PR? Are there any other blockers?
