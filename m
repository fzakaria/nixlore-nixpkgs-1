From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] vimPlugins.sqlite-lua: fix sqlite_clib_path path; add nvimRequireCheck
Date: Sun, 27 Oct 2024 21:43:33 +0000
Message-ID: <351758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351758
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done
Wrap path in a string. Verified it fixes our test downstream https://github.com/nix-community/nixvim/blob/a20fbbc4b9665ec215e7bea061a1d64f6fd652ce/tests/test-sources/plugins/by-name/yanky/default.nix#L63-L65 when pointing at this PR.

Resolves https://github.com/NixOS/nixpkgs/issues/351754

Error before:
```bash
 tests -i
Running 1 tests: plugins-by-name-yanky-default
error: builder for '/nix/store/lc7lr8ba65631rh3grsq69pz5j4zpbsy-example.drv' failed with exit code 1;
       last 14 log lines:
       > ERROR: Error detected while processing /nix/store/dzh55gi47pqyggn6i6l6rwkspffld510-init.lua:
       > E5113: Error while calling lua chunk: vim/_init_packages.lua:0: ...ck/myNeovimPackages/start/sqlite.lua/lua/sqlite/defs.lua:14: unexpected symbol near '/'
       > stack traceback:
       >    [C]: in function 'error'
       >       vim/_init_packages.lua: in function <vim/_init_packages.lua:0>
       >         [C]: in function 'require'
       >     ...k/myNeovimPackages/start/sqlite.lua/lua/sqlite/utils.lua:252: in function '__index'
       >         ...pack/myNeovimPackages/start/sqlite.lua/lua/sqlite/db.lua:667: in main chunk
       >         [C]: in function 'require'
       >     ...ck/myNeovimPackages/start/sqlite.lua/lua/sqlite/init.lua:66: in function '__index'
       >  ...imPackages/start/yanky.nvim/lua/yanky/storage/sqlite.lua:21: in function 'setup'
       >    .../myNeovimPackages/start/yanky.nvim/lua/yanky/history.lua:10: in function 'setup'
       >    ...dir/pack/myNeovimPackages/start/yanky.nvim/lua/yanky.lua:35: in function 'setup'
       >    /nix/store/dzh55gi47pqyggn6i6l6rwkspffld510-init.lua:13: in main chunk
       For full logs, run 'nix log /nix/store/lc7lr8ba65631rh3grsq69pz5j4zpbsy-example.drv'.
error: 1 dependencies of derivation '/nix/store/nvdmwb7r0rf6g5p6whyrynk4h6n6l5hd-plugins-by-name-yanky-default.drv' failed to build
```
After:
```bash
tests -i
Running 1 tests: plugins-by-name-yanky-default
```
- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] x86_64-darwin
  - [x] aarch64-darwin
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
- [24.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) (or backporting [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) and [24.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/351758
base-commit: 4734b2c5fe9aeb2eb09fa707614e8142b27d72a4
