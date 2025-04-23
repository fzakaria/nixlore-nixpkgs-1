From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] fontconfig: 2.16.0 -> 2.16.2
Date: Wed, 23 Apr 2025 06:30:25 +0000
Message-ID: <401037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401037
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.freedesktop.org/fontconfig/fontconfig/-/compare/2.16.0...2.16.2

This PR aims to fix [failing updater](https://nixpkgs-update-logs.nix-community.org/fontconfig/2025-04-15.log)

https://www.freedesktop.org/software/fontconfig/release/ does not include latest releases such as 2.6.1 and 2.6.2.

They use GitLab and the releases since 2.16.1.
It was announced in https://lists.freedesktop.org/archives/fontconfig/2025-March/007154.html.

This change drops man pages it looks not contained in the repository.
I don't know how to keep them in this update.

Before
---
```console
> nix build nixpkgs/nixos-unstable#fontconfig
> tree -a ./result-bin
./result-bin
├── bin
│   ├── fc-cache
│   ├── fc-cat
│   ├── fc-conflist
│   ├── fc-list
│   ├── fc-match
│   ├── fc-pattern
│   ├── fc-query
│   ├── fc-scan
│   └── fc-validate
└── share
    └── man
        ├── man1
        │   ├── fc-cache.1.gz
        │   ├── fc-cat.1.gz
        │   ├── fc-conflist.1.gz
        │   ├── fc-list.1.gz
        │   ├── fc-match.1.gz
        │   ├── fc-pattern.1.gz
        │   ├── fc-query.1.gz
        │   ├── fc-scan.1.gz
        │   └── fc-validate.1.gz
        └── man5
            └── fonts-conf.5.gz

6 directories, 19 files
```
After
---
```console
> nix build .#fontconfig
> tree -a ./result-bin
./result-bin
└── bin
    ├── fc-cache
    ├── fc-cat
    ├── fc-conflist
    ├── fc-list
    ├── fc-match
    ├── fc-pattern
    ├── fc-query
    ├── fc-scan
    └── fc-validate

2 directories, 9 files
```
## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [x] Tested, as applicable:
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
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

cc: @NixOS/freedesktop

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/401037
base-commit: ebc88c902f8c17c27683c23df6ed068716024074
