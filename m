From: "ReubenJ" <ReubenJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] juliaup: init at v1.17.13
Date: Sat, 19 Apr 2025 07:26:54 +0000
Message-ID: <399988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399988
X-GitHub-Login: ReubenJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[`juliaup`](https://github.com/JuliaLang/juliaup) is a Julia installer and version multiplexer.

Adding it to `nixpkgs` is useful for easy access to old, unsupported versions of Julia, or also for quickly trying development versions of Julia.

Last year, #184592 started working on adding `juliaup`, but it looks like there were some issues with self-updating and linking/not linking the `julia` binaries installed by the tool. Additionally, the `juliaup` README specifically says that they do not support installing the tool from any source other than their install script at this time, leading the PR's author to abandon efforts for the time being.

I decided to try adding the package again because issues linked in #184592 in the `juliaup` repo have been addressed and/or closed. ~Compared to the previous attempt that set `doCheck = false`, only two failing tests are skipped here. The rest of the tests pass.~ Edit: didn't initially test in sandbox, so there are more tests failing.

I would greatly appreciate access to `juliaup` as some specific tools within the ecosystem ([`BinarBuilder`](https://binarybuilder.org/), in particular, relies on `v1.7`) rely on older versions of `julia` that are not supported in `nixpkgs`--especially not on `aarch64-darwin`. Getting `juliaup` added to the repository seems to be a much easier route than adding support/updating older versions of `julia` directly.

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
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [25.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/399988
base-commit: 6d13e292ab63335a9fc003e7fa08368b8fa8abf4
