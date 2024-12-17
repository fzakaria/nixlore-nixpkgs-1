From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] zsh-autosuggestions-abbreviations-strategy: init at 1.1.1
Date: Tue, 17 Dec 2024 19:42:39 +0000
Message-ID: <365976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365976
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds `zsh-autosuggestions-abbreviations-strategy`, a useful ZSH strategy for `zsh-autosuggestions` that integrates it with `zsh-abbr`.

Note that I'm currently waiting on a release tag to be made for v1.1.1 (see the relevant [issue](https://github.com/olets/zsh-autosuggestions-abbreviations-strategy/issues/2)). Until then, I just pin to a specific commit. I think it's fine to merge this before that, but if we want to wait, I'm fine with that too.

While I'm here, some questions on best practices:
- I see other ZSH plugins packaged with Nix using other `mkDerivation` arguments, like `strictDeps`, `dontConfigure`, `dontBuild`, whatever. The [relevant reference documentation](https://nixos.org/manual/nixpkgs/stable/#sec-using-stdenv) didn't go very in-depth into what each of these did, so I don't have any of them added here. If any of them are recommended, I'm happy to add them.
- I'm currently adding both the `.zsh` and the `.plugin.zsh` as build artifacts. The `.plugin.zsh` one just seems to call the other one, so I'm not sure if it's necessary.
- How can I test whether the package works on other platforms? `zsh-abbr` is marked with `platforms.all` while `zsh-autosuggestions` is only marked for `platforms.unix`. Should I be cross-compiling here?
- I may be overusing `pname` for naming the file, grabbing the correct repo, etc. I mainly did this because, with such a long package name, it's easy to slightly misspell and get a frustrating bug. I accidentally did this while creating the package, accidentally naming the folder `zsh-autosuggestions-abbreviation-strategy` instead of `zsh-autosuggestions-abbreviations-strategy`. Notice the difference? Me neither.

If you have any other nitpicks, feel free to let me know!

## Things done

- Built on platform(s)
  - [x] x86_64-linux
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
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [25.05 Release Notes](https://gitissuehub.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/365976
base-commit: 959dee99129777e1d58841db740cfe674dabd114
