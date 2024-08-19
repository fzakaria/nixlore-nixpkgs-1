From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: simplify neovim plugin addition
Date: Mon, 19 Aug 2024 22:13:41 +0000
Message-ID: <335931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335931
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
The way to package neovim plugins (ie, lua-based) is a bit obscure, and this for historical reasons. 


=== some history ===
Neovim plugins are packaged with the `buildNeovimPlugin` function while vim plugins are packaged with `buildVimPlugin`.
`buildVimPlugin` is simple: unpack folder + generate doc. 
`buildNeovimPlugin` is more complex. `buildNeovimPlugin` takes a lua package (by name currently), and reinstalls it via luarocks with a different luarocks config that does a "flat" install (by default luarocks install files in different  lib/ and share/ subfolders. As neovim reads from the plugin folder in runtimepath, a "flat" install installs everything in a single folder).

When I introduced neovim plugins as derivatives of lua packages (with the goal of automatic dependencies), many things were brittle in the lua ecosystem (broken updater, bugs in LUA_PATH generation etc) and uploading rockspecs to luarocks.org was a lot of work. So I designed it such that one quickly revert/switch back the lua-based plugins to the traditional vim infrastructure.
=== end ===

The lua-based infrastructure is now robust thanks mostly to the rocks.nvim team so this complexity is unnecessary (and Lazy.nvim and rocks.nvim can now install plugins from luarocks !).
Now is a good time for a cleanup and make it easier to contribute.

Right now to add a neovim plugin, you must:
1. add it as a lua plugin
2. run the lua updater
3. add it as a vim plugin && run the vim 
or 3bis. add a `buildNeovimPlugin` call to pkgs/applications/editors/vim/plugins/overrides.nix

3/ is redundant with 2. 3bis doesn't look that complex `haskell-tools-nvim = neovimUtils.buildNeovimPlugin { luaAttr = "haskell-tools-nvim"; };` but it isn't very discoverable ( a bunch of `buildNeovimPlugin` calls scattered in `overrides.nix`).
The `vimPlugins` is a composition of overlays so we could add an overlay generated from a list of neovim plugin ( 
pkgs/applications/editors/vim/plugins/neovim-plugin-names ) ? but then how to reconcile it with `maintainers/scripts/luarocks-packages.csv`, we would have 2 source of truths.
We could have the luarocks updater spit the pkgs/applications/editors/vim/plugins/neovim-plugin-names. The updater would process neovim luarocks packages differently from other luarocks packages.
We could encode the fact that the package is a neovim plugin either into maintainers/scripts/luarocks-packages.csv or have `luarocks(2nix)` tell us (if the rockspec contains a "neovim" label for instance). 

Sorry for the wall of text, I dont have any proposition I am satisfied with so looking forward for ideas.

cc @GaetanLepage @mrcjkb

---
GitHub: https://github.com/NixOS/nixpkgs/issues/335931
