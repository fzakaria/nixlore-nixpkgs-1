From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] neovimUtils.wrapNeovimUnstable: support vim.o.exrc
Date: Fri, 23 May 2025 11:38:16 +0000
Message-ID: <395991.rc2104408078@nixpkgs.nixlore.dev>
In-Reply-To: <395991.rc2104336386@nixpkgs.nixlore.dev>
References: <395991@nixpkgs.nixlore.dev> <395991.rc2104336386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395991#discussion_r2104408078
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

ugh it is vim with stable and lua with unstable...

Edit: no, actually it isnt it is vim for both

source for that claim

https://github.com/NixOS/nixpkgs/blob/241e9dbf00706755a99299780a7d377c4207d0b4/pkgs/applications/editors/neovim/wrapper.nix#L122-L124

https://github.com/NixOS/nixpkgs/blob/241e9dbf00706755a99299780a7d377c4207d0b4/pkgs/applications/editors/neovim/wrapper.nix#L100-L102

https://github.com/NixOS/nixpkgs/blob/241e9dbf00706755a99299780a7d377c4207d0b4/pkgs/applications/editors/neovim/wrapper.nix#L355
