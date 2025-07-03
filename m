From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] noseyparker: add shell completions and manpages
Date: Thu, 03 Jul 2025 08:34:49 +0000
Message-ID: <422012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422012
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream introduced these assets in 0.17.0 https://github.com/praetorian-inc/noseyparker/blob/1e9e4141c01a27850f203ab4b9457ab7415d7872/CHANGELOG.md?plain=1#L402-L406

Follow https://github.com/NixOS/nixpkgs/pull/329719

tree
```console
> tree
.
├── bin
│   └── noseyparker-cli
└── share
    ├── bash-completion
    │   └── completions
    │       └── noseyparker-cli.bash
    ├── fish
    │   └── vendor_completions.d
    │       └── noseyparker-cli.fish
    ├── man
    │   └── man1
    │       ├── noseyparker-annotations-export.1.gz
    │       ├── noseyparker-annotations-import.1.gz
    │       ├── noseyparker-annotations.1.gz
    │       ├── noseyparker-datastore-export.1.gz
    │       ├── noseyparker-datastore-init.1.gz
    │       ├── noseyparker-datastore.1.gz
    │       ├── noseyparker-generate-json-schema.1.gz
    │       ├── noseyparker-generate-manpages.1.gz
    │       ├── noseyparker-generate-shell-completions.1.gz
    │       ├── noseyparker-generate.1.gz
    │       ├── noseyparker-github-repos-list.1.gz
    │       ├── noseyparker-github-repos.1.gz
    │       ├── noseyparker-github.1.gz
    │       ├── noseyparker-report.1.gz
    │       ├── noseyparker-rules-check.1.gz
    │       ├── noseyparker-rules-list.1.gz
    │       ├── noseyparker-rules.1.gz
    │       ├── noseyparker-scan.1.gz
    │       ├── noseyparker-summarize.1.gz
    │       └── noseyparker.1.gz
    └── zsh
        └── site-functions
            └── _noseyparker-cli

11 directories, 24 files
```
## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] x86_64-darwin
  - [x] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [x] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [Nixpkgs 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes/rl-2511.section.md) (or backporting [25.05](https://github.com/NixOS/nixpkgs/blob/master/doc/manual/release-notes/rl-2505.section.md) Nixpkgs Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
- [NixOS 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2511.section.md) (or backporting [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) NixOS Release notes)
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other contributing documentation in corresponding paths.

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/422012
base-commit: c5bdeccf550fb5e790b9117a01104fa555483653
