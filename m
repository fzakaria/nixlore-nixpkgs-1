From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lunarvim: init at 1.3.0
Date: Sat, 14 Oct 2023 18:39:46 +0000
Message-ID: <261103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261103
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Follow-up to #257063. Closes NixOS/nixpkgs#178488 and LunarVim/LunarVim#1507.

**Differences to the original PR:**

* Implemented `globalConfig` to replicate [neovimRcContent](https://github.com/NixOS/nixpkgs/blob/266e0f99a483d8e699f32b050c55981fd950de70/pkgs/applications/editors/neovim/wrapper.nix#L33)) by inserting a line [here](https://github.com/LunarVim/LunarVim/blob/15dc5292922b8b6009db645225bfee1f26796a68/lua/lvim/config/init.lua#L69) prior to the post-load hook for the configuration.
* Implemented `nvimAlias`, `viAlias` and `vimAlias` by mimicking [neovim](https://github.com/NixOS/nixpkgs/blob/266e0f99a483d8e699f32b050c55981fd950de70/pkgs/applications/editors/neovim/wrapper.nix#L97).
* Instead of invoking `install_bin.sh`, I generate the launch script manually. This turns out to be simpler since I need to replace the `nvim` call to be compatible with `nvimAlias` anyway.
* I include `cargo`, `make` and `nodejs` as per [LunarVim's prerequisites](https://www.lunarvim.org/docs/installation#prerequisites).
* I include `curl`, `gzip`, `gnutar` and `unzip` as per [mason.nvim's requirements](https://github.com/williamboman/mason.nvim/blob/cd7835b15f5a4204fc37e0aa739347472121a54c/README.md#requirements).
* LunarVim (mason.nvim) will automatically pull `lua-language-server` out of the box as soon as a Lua file is opened; this will happen for virtually every user since the configuration is in Lua. However, the mason.nvim installation is not functional, as the Nixpkgs derivation does some [extra stuff](https://github.com/NixOS/nixpkgs/blob/nixos-23.05/pkgs/development/tools/language-servers/lua-language-server/default.nix) to make things work. I'm solving this by adding `lua-language-server` manually and giving our version priority by causing the mason.nvim binary path to be appended rather than prepended. This will also allow users to easily override any other language server binaries causing problems.
* I include `stdenv.cc` to get nvim-treesitter to work.
* I generate the [default configuration](https://github.com/NixOS/nixpkgs/pull/257063#issuecomment-1762467047).
* I'm pulling in a [patch to fix Nerd Fonts](https://github.com/NixOS/nixpkgs/pull/257063#issuecomment-1745611597) until the next release is pushed.

<del>

**Considerations:**

* [telescope.nvim](https://github.com/nvim-telescope/telescope.nvim/tree/74ce793a60759e3db0d265174f137fb627430355#getting-started) technically does not declare `fd` and `ripgrep` as required dependencies, but we're including them by default anyway (also see LunarVim/lunarvim.org#333). This makes sense to me since LunarVim's philosophy is to have "sane defaults", but I have no real conviction here.
* Following this logic, should we also include `lazygit` by default as per LunarVim's [optional feature prerequisites](https://www.lunarvim.org/docs/installation#optional-feature-prerequisites)?
* I also agree with the logic [here](https://github.com/NixOS/nixpkgs/pull/257063#issuecomment-1760334474) that installing all the optional dependencies for [mason.nvim](https://github.com/williamboman/mason.nvim/blob/cd7835b15f5a4204fc37e0aa739347472121a54c/lua/mason/health.lua#L177) would be overkill.

</del>

Thanks! :smile_cat:

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/261103
base-commit: a3708ce91cb36b05a57bb900f567ea6d567949bf
