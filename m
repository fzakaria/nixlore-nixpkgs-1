From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] beamPackages.mixRelease: support escript properly
Date: Mon, 05 May 2025 16:27:37 +0000
Message-ID: <404412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404412
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is convenient to use `mixRelease` as a starting place for releasing an `escript` for a `mix` project, but prior to this PR you need to remember to do multiple things for that to work:
1. Perform the `mix do escript.build`.
3. Copy the resulting script to `$out/bin`.
4. Specify `erlang` as a `buildInput` so that the resulting script does not have non-deterministic behavior related to whatever `escript` binary happens to be in the path at runtime.

That third step is sneaky enough that it isn't even currently performed as part of the `ex_doc` package's build. You can see the following at the top of that package's output:
```
#! /usr/bin/env escript
```
This, of course, will entirely fail if `erlang` is not installed on the system and it may have unreliable results if the version of Erlang on the system is different than the one used to build `ex_doc`.

The changes in this PR allow building `escript` packages with ease. I've applied the new capability to both `ex_doc` and `protoc-gen-elixir` in separate commits.

The top of the `ex_doc` binary now correctly looks like:
```
/nix/store/5b9fywb7dskr3dpvv8x3gnkhs2i014ps-erlang-27.3.3/bin/escript
```
Does this make `mixRelease` do too much? I could see that argument. This could also be done as e.g. `beamPackages.escriptRelease` that built on `mixRelease` with some simple overrides; could be cleaner, but not sure it's worth the extra file. Plus, given `escript` is an Erlang thing, that particular name choice is probably not good because it doesn't imply the `mix` tool is involved at all.

## Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/404412
base-commit: d6abbec93e4288a9d6fff73e968e826f8d0a95f8
