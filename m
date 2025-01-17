From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] doc/neovim: better document the wrappers
Date: Fri, 17 Jan 2025 01:13:20 +0000
Message-ID: <373805.rc1919427580@nixpkgs.nixlore.dev>
In-Reply-To: <373805.patch.3cfdac0f3258@nixpkgs.nixlore.dev>
References: <373805@nixpkgs.nixlore.dev> <373805.patch.3cfdac0f3258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373805#discussion_r1919427580
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/neovim.section.md b/doc/languages-frameworks/neovim.section.md
> @@ -33,7 +51,78 @@ neovim-qt.override {
> [...]
> +- `autowrapRuntimeDeps`: append to PATH runtime dependencies of your plugins. For instance `rest.nvim` requires `curl` to work. Enabling `autowrapRuntimeDeps` adds it to the PATH visible by your neovim wrapper (but not your global PATH).
> +  neovim wrapper.
> +- `luaRcContent`: extra lua code to add to the generated `init.lua`
> +- `neovimRcContent`: extra vimL code sourced by the generated init.lua
> +- `wrapperArgs`: extra arguments forwarded to the `makeWrapper` call
> +- `wrapRc`: nix not being able to write in your $HOME, nixpkgs loads the
> +  generated neovim configuration via its  `-u` argument, i.e. : `-u /nix/store/...generatedInit.lua`. This has sideeffects like preventing neovim to read your config in `$XDG_CONFIG_HOME` (see bullet 7 of [`:help startup`](https://neovim.io/doc/user/starting.html#_initialization) in neovim). Disable it if you want to generate your own wrapper. You can still reuse while reusing the logic of the nixpkgs wrapper and access the generated config via `neovim.passthru.initRc`.
> +- `plugins`: a list of plugins to add to the wrapper.

```suggestion
- `luaRcContent`: Extra lua code to add to the generated `init.lua`.
- `neovimRcContent`: Extra vimL code sourced by the generated `init.lua`.
- `wrapperArgs`: Extra arguments forwarded to the `makeWrapper` call.
- `wrapRc`: Nix, not being able to write in your `$HOME`, loads the
  generated Neovim configuration via its  `-u` argument, i.e. : `-u /nix/store/...generatedInit.lua`. This has side effects like preventing Neovim from reading your config in `$XDG_CONFIG_HOME` (see bullet 7 of [`:help startup`](https://neovim.io/doc/user/starting.html#_initialization) in Neovim). Disable it if you want to generate your own wrapper. You can still reuse while reusing the logic of the nixpkgs wrapper and access the generated config via `neovim.passthru.initRc`.
- `plugins`: A list of plugins to add to the wrapper.
```
