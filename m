From: "ibbem" <ibbem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib.fileset.gitTracked: Allow clones of shallow repositories
Date: Wed, 31 Jan 2024 16:08:56 +0000
Message-ID: <285301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285301
X-GitHub-Login: ibbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes
Allow `lib.fileset.gitTracked` on shallow repositories when using a Nix version that supports `shallow` in `builtins.fetchGit`.

I stumbled upon this issue when trying to use the `lib.fileset` library in a repository which builds the Nix expression in a GitHub Action. By default, GitHub actions clone a shallow repository, hence the Nix expression, which worked locally, failed in CI.

As far as I understand it, the only reason shallow clones are not the default in `builtins.fetchGit` is that [`revCount` can't be provided when cloning a shallow repository](https://github.com/NixOS/nix/commit/d1165d8791f559352ff6aa7348e1293b2873db1c). However, `revCount` isn't used or exposed by `lib.fileset`. Hence, allowing cloning shallow repositories makes `gitTracked` more general without any drawbacks.

Notice that not all supported Nix versions support cloning shallow Git repositories, hence this behavior should not be relied upon for backwards compatible code.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Sandboxing enabled in `nix.conf`
- [x] Tested, as applicable:
  - [x] run `nix-build lib/tests/release.nix`
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/285301
base-commit: 571a07d7745a7d69f8d611d0d57ca08d2f3c9d69
