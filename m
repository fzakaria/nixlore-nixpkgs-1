From: "dairyisscary" <dairyisscary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nushell: 0.88.0 -> 0.88.1
Date: Fri, 15 Dec 2023 21:50:47 +0000
Message-ID: <274547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274547
X-GitHub-Login: dairyisscary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Fixes a regression in redirection.
https://github.com/nushell/nushell/releases/tag/0.88.1

I could not get the plugins to compile on `aarch64-darwin` without an env var (though linux compiled just fine):
```console
$ nix build .#nushellPlugins.gstat
error: builder for '/nix/store/2w9hxkpz4sm8yfv8y6dsbnzl8fz0bws2-nushell_plugin_gstat-0.88.1.drv' failed with exit code 101;
       last 10 log lines:
       >    Compiling libproc v0.14.2
       > error: failed to run custom build command for `libproc v0.14.2`
       >
       > Caused by:
       >   process didn't exit successfully: `/private/tmp/nix-build-nushell_plugin_gstat-0.88.1.drv-0/source/target/release/build/libproc-d9e3190a62ca2d5a/build-script-build` (exit status: 101)
       >   --- stderr
       >   thread 'main' panicked at /private/tmp/nix-build-nushell_plugin_gstat-0.88.1.drv-0/nushell_plugin_gstat-0.88.1-vendor.tar.gz/bindgen/lib.rs:611:31:
       >   Unable to find libclang: "couldn't find any valid shared libraries matching: ['libclang.dylib'], set the `LIBCLANG_PATH` environment variable to a path where one of these files can be found (invalid: [])"
       >   note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
       > warning: build failed, waiting for other jobs to finish...
       For full logs, run 'nix log /nix/store/2w9hxkpz4sm8yfv8y6dsbnzl8fz0bws2-nushell_plugin_gstat-0.88.1.drv'.
```
## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [x] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) (or backporting [23.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md) and [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/274547
base-commit: 271235e3891e6825fd7dbe94d45e229e41283b3a
