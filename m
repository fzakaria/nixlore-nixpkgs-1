From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] luaPackages: update on 2025-06-19
Date: Thu, 19 Jun 2025 04:13:32 +0000
Message-ID: <418045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418045
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

Pulled out `luarocks` since that was handled in https://github.com/NixOS/nixpkgs/pull/414504 and just waiting for staging cycle. @mrcjkb @teto do we need to hold off on the `luarocks-build-X` derivations, as well?

I also see this check error introduced in https://github.com/NixOS/nixpkgs/pull/417200 when I was building the `luaPackages` set before creating the PR.
```
building '/nix/store/59qyvg35adrm6jgl8yvwr9pswc4z6yah-lua5.2-rocks-dev.nvim-1.8.0-1.drv'...
lua5.2-rocks-dev.nvim> structuredAttrs is enabled
lua5.2-rocks-dev.nvim> Sourcing luarocks-check-hook.sh
lua5.2-rocks-dev.nvim> Running phase: unpackPhase
lua5.2-rocks-dev.nvim> unpacking source archive /nix/store/c9d853k6wzwsf6rd1s4sgh18wq65m8ks-source
lua5.2-rocks-dev.nvim> source root is source
lua5.2-rocks-dev.nvim> Running phase: patchPhase
lua5.2-rocks-dev.nvim> Running phase: updateAutotoolsGnuConfigScriptsPhase
lua5.2-rocks-dev.nvim> Running phase: configurePhase
lua5.2-rocks-dev.nvim> Running phase: buildPhase
lua5.2-rocks-dev.nvim> Running phase: checkPhase
lua5.2-rocks-dev.nvim> E5113: Error while calling lua chunk: ...fa6xs-lua5.2-penlight-1.14.0-3/share/lua/5.2/pl/path.lua:26: pl.path requires LuaFileSystem
lua5.2-rocks-dev.nvim> stack traceback:
lua5.2-rocks-dev.nvim>  [C]: in function 'error'
lua5.2-rocks-dev.nvim>  ...fa6xs-lua5.2-penlight-1.14.0-3/share/lua/5.2/pl/path.lua:26: in main chunk
lua5.2-rocks-dev.nvim>  [C]: in function 'require'
lua5.2-rocks-dev.nvim>  ...pz-lua5.2-busted-2.2.0-1/share/lua/5.2/busted/runner.lua:3: in main chunk
lua5.2-rocks-dev.nvim>  [C]: in function 'require'
lua5.2-rocks-dev.nvim>  ...d-2.2.0-1/busted-2.2.0-1-rocks/busted/2.2.0-1/bin/busted:3: in function 'fn'
lua5.2-rocks-dev.nvim>  ...0bbqq7nrxh212cavq2966d7875j-lua5.2-nlua-0.3.1-1/bin/nlua:89: in main chunk
```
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
- [Nixpkgs 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes/rl-2511.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/doc/manual/release-notes/rl-2505.section.md) Nixpkgs Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
- [NixOS 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2511.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) NixOS Release notes)
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other contributing documentation in corresponding paths.

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/418045
base-commit: 19a21665d54952c632270ee7231f09e2de91b526
