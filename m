From: "Ten0" <Ten0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/zsh/ohMyZsh: Allow disabling loading oh-my-zsh on a per-user basis
Date: Fri, 09 Feb 2024 17:48:01 +0000
Message-ID: <287535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287535
X-GitHub-Login: Ten0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Currently when oh-my-zsh is enabled system-wide, and an individual user also specifies that they want to load another version of oh-my-zsh (via e.g. home-manager), only the system version gets loaded, and not the per-user-overridden version.

This is because when initializing an interactive shell, the files are loaded in the following order:
- `/etc/zshenv` -> we set nothing particular here
- `~/.zshenv` -> here, home-manager sets `$ZSH` if package was overridden by the user
- `/etc/zshrc` -> we set `$ZSH` here, and run `$ZSH/oh-my-zsh.sh`
- `~/.zshrc` -> here, home-manager runs `$ZSH/oh-my-zsh.sh`, sourcing again the system's `$ZSH`, not the user's `$ZSH`, because $ZSH was set by `/etc/zshrc`.

In order to allow individual users to override the oh-my-zsh version that gets loaded (or even disable it entirely and load something different), on a system where it's otherwise enabled globally, and to avoid it being enabled twice if specified in the user's `.zshrc`, we read an additional `$ETC_ZSHRC_DONT_LOAD_OH_MY_ZSH` variable, and if set, we actually don't load `oh-my-zsh`.

(The next step will be to PR Home Manager so that they also set this variable when oh-my-zsh is enabled there.)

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
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) (or backporting [23.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md) and [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/287535
base-commit: 7eb4d990bd9739510995d71dade1467e07fb9404
