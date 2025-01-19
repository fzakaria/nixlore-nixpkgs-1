From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/1]_vimPlugins.rocks-nvim:_add_initLua_for_a_working_ou?= =?utf-8?q?t_of_the_box_exper=E2=80=A6?=
Date: Sun, 19 Jan 2025 15:15:01 +0000
Message-ID: <375083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375083
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

…ience

currently triggers
```
Error executing vim.schedule lua callback: ...-luajit2.1-nvim-nio-1.10.0-1/share/lua/5.1/nio/tasks.lua:100: Async task failed without callback: The coroutine failed with this message:                                                                         
...uajit2.1-nvim-nio-1.10.0-1/share/lua/5.1/nio/control.lua:145: /usr/bin/env: ‘lua’: No such file or directory                                                                                                                                                 
                                                                                                                                                                                                                                                                
stack traceback:                                                                                                                                                                                                                                                
        [C]: in function 'error'                                                                                                                                                                                                                                
        ...uajit2.1-nvim-nio-1.10.0-1/share/lua/5.1/nio/control.lua:145: in function 'wait'                                                                                                                                                                     
        /home/teto/rocks.nvim/lua/rocks/state.lua:43: in function 'installed_rocks'           
```
which might be why I had thios in my config (not sure).
```
vim.g.rocks_nvim.luarocks_config = {
  ["rocks_trees"] = {
    {
      ["name"] = "rocks.nvim",
      ["root"] = "/home/teto/.local/share/nvim/rocks"
    },
    {
      ["name"] = "rocks-generated.nvim",
      ["root"] = "/nix/store/1k2nlfxwhzf4nn4ldqszqd3dlxrbcm3w-luajit2.1-luarocks-3.11.1-1"
    },
}

```
## Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [25.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/375083
base-commit: 4ae67c716e56ba9e5dea42d91aae780b488dd254
