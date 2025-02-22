From: "pitkling" <pitkling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] py7zr: init at 0.22.0; pyppmd: init at 1.1.1; pybcj: init at 1.0.3; multivolumefile: init at 0.2.3; inflate64: init at 1.0.1
Date: Sat, 22 Feb 2025 20:18:49 +0000
Message-ID: <384329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384329
X-GitHub-Login: pitkling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Continues the work done by @poperigby (in PR #365111) and @ByteSudoer (in PR #324293).

* closes #365111
* closes #324293
* closes #324207

## Commit Explanation:
* The first five commits are just a cleanup of the commit history of PR #365111. Otherwise **no** changes.
* Commit six adds me as a maintainer to the related `pyzstd`. It was originally part of PR #365111 but has been added in another PR #381975 by @MattSturgeon that has been merged.
* The remaining commits are new changes by me. The commits are temporary to ease reviews of anyone that previously reviewed PR #365111. I'll squash them into the corresponding package-related commits later on.
    * They mostly just activate standard python checks (as suggested by @MattSturgeon in [this comment](https://github.com/NixOS/nixpkgs/pull/365111#issuecomment-2674996025)).
    * There are also two substitutes to fix minor problems in the upstream packages:
        * an inaccessible mirror in test of `py7zr` (upstream PR: miurahr/py7zr#637)
        * typo in `pyproject.toml` of `multivolumefile` ([upstream PR](https://codeberg.org/miurahr/multivolume/pulls/9))

## Potential Reviewers
* @poperigby, @ByteSudoer: initiated previous PRs for these packages
* @MattSturgeon: cherry picked the related `pyzstd` from the original PRs
* @natsukium: gave a lot of helpful feedback on the cherry-picked `pyzstd` in PR #381975

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/384329
base-commit: 2a9e69ed69eb1f007da2f711c7e9e88bb57e56b0
