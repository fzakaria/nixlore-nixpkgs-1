From: "kuznetsss" <kuznetsss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Neovim hangs on editing cpp header
Date: Mon, 06 Jan 2025 19:18:55 +0000
Message-ID: <371529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371529
X-GitHub-Login: kuznetsss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

Neovim from nixpkgs hangs with 100% CPU usage when editing a cpp header file. Using neovim from homebrew with the same config works fine. The issue is related to treesitter parser (see steps to reproduce below).

## Steps To Reproduce

Steps to reproduce the behavior:

1. Create file `repro.lua`:
```lua
local root = vim.fn.fnamemodify("./.repro", ":p")

-- set stdpaths to use .repro
for _, name in ipairs({ "config", "data", "state", "cache" }) do
    vim.env[("XDG_%s_HOME"):format(name:upper())] = root .. "/" .. name
end

-- bootstrap lazy
local lazypath = root .. "/plugins/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
    vim.fn.system({
        "git",
        "clone",
        "--filter=blob:none",
        "--single-branch",
        "https://github.com/folke/lazy.nvim.git",
        lazypath,
    })
end
vim.opt.runtimepath:prepend(lazypath)

-- install plugins
local plugins = {
    {
        "nvim-treesitter/nvim-treesitter",
        build = ":TSUpdate",
        event = { "BufReadPre", "BufNewFile" },
        enabled = true,
        config = function()
            require("nvim-treesitter.configs").setup({
                ensure_installed = "cpp",
                highlight = { enable = true },
                indent = { enable = true },
            })
        end,
    },
}
require("lazy").setup(plugins, {
    root = root .. "/plugins",
})
```
2. Create file `header.hpp`:
```cpp
class Foo {

    std::function<void()> cb_;
public:
};

```
3. `nix shell nixpkgs#nvim`
4. `nvim -u repro.lua header.hpp`
5. On the line 2 (the empty one after `class Foo {`), switch to insert mode and type `util::`
6. Neovim hangs

Repeating these steps with neovim from homebrew doesn't cause any issue.

## Expected behavior

Neovim works fine.

## Screenshots

## Additional context
```bash
➜ nvim -V1 -v
NVIM v0.10.3
Build type: Release
LuaJIT 2.1.1713773202

   system vimrc file: "$VIM/sysinit.vim"
  fall-back for $VIM: "
/nix/store/fg597yls6lg1kj6ldj6fghgyydc3jj88-neovim-unwrapped-0.10.3/share/nvim
```
## Metadata

- system: `"aarch64-darwin"`
 - host os: `Darwin 23.6.0, macOS 14.7.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

## Notify maintainers

@manveru @rvolosatovs
Sorry if I ping wrong people here. It is quite challenging to figure out who from neovim team is maintaining the package.

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/371529
