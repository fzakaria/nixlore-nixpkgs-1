From: "lucc" <lucc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Neovim treesitter plugin conflicts with bundled treesitter grammer
Date: Mon, 22 Jan 2024 15:37:19 +0000
Message-ID: <282927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282927
X-GitHub-Login: lucc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When opening a help file in neovim some red error messages are printed on random lines in the buffer.

### Steps To Reproduce

Steps to reproduce the behavior:

1. Use this `default.nix` file:
~~~nix
{ pkgs ? import <nixpkgs> { }, ... }:
let
  neovim-with-treesitter = callback:
    pkgs.neovim.override {
      configure = {
        customRC = ''
          lua <<EOL
          require'nvim-treesitter.configs'.setup {
            highlight = { enable = true }
          }
          EOL
        '';
        packages.foo.start = [
          (pkgs.vimPlugins.nvim-treesitter.withPlugins callback)
        ];
      };
    };
in
{
  broken = neovim-with-treesitter (p: [ ]);
  ok = neovim-with-treesitter (p: [ p.vimdoc ]);
}
~~~
2. build the two derivations `nix-build -A broken --out-link result-broken && nix-build -A ok --out-link result-ok`
2. try `result-broken/bin/nvim +h`
3. observe the red error message in the corner of the help window

### Expected behavior

No error messages, like with `result-ok/bin/nvim +h`.

### Additional context

The problem can also be seen with `:checkhealth` in the section for nvim-treesitter. Depending on which parsers are explicitly installed to hide the bundled parsers one can see these kind of errors (for the bundled parsers, with the `broken` derivation from above):
~~~
The following errors have been detected: ~
- ERROR c(highlights): ...ed-0.9.5/share/nvim/runtime/lua/vim/treesitter/query.lua:259: query: invalid node type at position 242 for language c
  c(highlights) is concatenated from the following files:
  | [ERROR]:"/nix/store/v244gg3vm6hasg25g5r5q8c95cnfmkn0-vim-pack-dir/pack/myNeovimPackages/start/nvim-treesitter/queries/c/highlights.scm", failed to load: ...ed-0.9.5/share/nvim/runtime/lua/vim/treesitter/query.lua:259: query: invalid node type at position 242 for language c
- ERROR c(folds): ...ed-0.9.5/share/nvim/runtime/lua/vim/treesitter/query.lua:259: query: invalid node type at position 289 for language c
  c(folds) is concatenated from the following files:
  | [ERROR]:"/nix/store/v244gg3vm6hasg25g5r5q8c95cnfmkn0-vim-pack-dir/pack/myNeovimPackages/start/nvim-treesitter/queries/c/folds.scm", failed to load: ...ed-0.9.5/share/nvim/runtime/lua/vim/treesitter/query.lua:259: query: invalid node type at position 289 for language c
- ERROR c(indents): ...ed-0.9.5/share/nvim/runtime/lua/vim/treesitter/query.lua:259: query: invalid node type at position 1109 for language c
  c(indents) is concatenated from the following files:
  | [ERROR]:"/nix/store/v244gg3vm6hasg25g5r5q8c95cnfmkn0-vim-pack-dir/pack/myNeovimPackages/start/nvim-treesitter/queries/c/indents.scm", failed to load: ...ed-0.9.5/share/nvim/runtime/lua/vim/treesitter/query.lua:259: query: invalid node type at position 1109 for language c
- ERROR lua(highlights): ...ed-0.9.5/share/nvim/runtime/lua/vim/treesitter/query.lua:259: query: invalid node type at position 3670 for language lua
  lua(highlights) is concatenated from the following files:
  | [ERROR]:"/nix/store/v244gg3vm6hasg25g5r5q8c95cnfmkn0-vim-pack-dir/pack/myNeovimPackages/start/nvim-treesitter/queries/lua/highlights.scm", failed to load: ...ed-0.9.5/share/nvim/runtime/lua/vim/treesitter/query.lua:259: query: invalid node type at position 3670 for language lua
- ERROR lua(injections): ...ed-0.9.5/share/nvim/runtime/lua/vim/treesitter/query.lua:259: query: invalid node type at position 3422 for language lua
  lua(injections) is concatenated from the following files:
  | [ERROR]:"/nix/store/v244gg3vm6hasg25g5r5q8c95cnfmkn0-vim-pack-dir/pack/myNeovimPackages/start/nvim-treesitter/queries/lua/injections.scm", failed to load: ...ed-0.9.5/share/nvim/runtime/lua/vim/treesitter/query.lua:259: query: invalid node type at position 3422 for language lua
- ERROR vimdoc(highlights): ...ed-0.9.5/share/nvim/runtime/lua/vim/treesitter/query.lua:259: query: invalid node type at position 615 for language vimdoc
  vimdoc(highlights) is concatenated from the following files:
  | [ERROR]:"/nix/store/v244gg3vm6hasg25g5r5q8c95cnfmkn0-vim-pack-dir/pack/myNeovimPackages/start/nvim-treesitter/queries/vimdoc/highlights.scm", failed to load: ...ed-0.9.5/share/nvim/runtime/lua/vim/treesitter/query.lua:259: query: invalid node type at position 615 for language vimdoc
~~~

### Notify maintainers

maintainer of neovim: @manveru, @rvolosatovs
maintainer of nvim-treesitter: @figsoda

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.72, NixOS, 24.05 (Uakari), 24.05.20240119.bbe7d8f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/store/11zbgb8j7wnnccbbjcq0q556h28g7p4r-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/282927
