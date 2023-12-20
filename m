From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] [RFC 140 2a] `pkgs/by-name`: Enforce for new packages
Date: Wed, 20 Dec 2023 01:15:03 +0000
Message-ID: <275539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275539
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [!note]
> An open call for the final review and merge was held on 2024-01-15, see https://github.com/NixOS/nixpkgs/pull/275539#issuecomment-1892513546

## Context

This is part of the effort to implement [RFC 140](https://github.com/NixOS/rfcs/pull/140), aka `pkgs/by-name`. While [previous PRs](https://github.com/NixOS/nixpkgs/pull/237439) already enabled users to define packages using `pkgs/by-name`, there's still thousands of packages still using `all-packages.nix`, and new ones added [every day](https://github.com/NixOS/nixpkgs/commits/master/pkgs/top-level/all-packages.nix).

This PR is part of the [RFC 140 migration plan](https://github.com/NixOS/nixpkgs/issues/258650), building on top of https://github.com/NixOS/nixpkgs/pull/272395 and https://github.com/NixOS/nixpkgs/pull/274591.

This work is sponsored by [Antithesis](https://antithesis.com/) and [Tweag](https://www.tweag.io/) :sparkles:

## Changes

This PR prevents _new_ packages using `pkgs.callPackage` from being defined not in `pkgs/by-name`. Instead the `pkgs/by-name` directory has to be used instead. This the A-side of [Part 2 of the RFC](https://github.com/NixOS/rfcs/blob/master/rfcs/0140-simple-package-paths.md#pr-2-automated-migration).

This doesn't affect packages defined using alternate `callPackage`'s like `libsForQt5.callPackage` or `callPackages`, which `pkgs/by-name` cannot handle (yet?).

> [!Note]
> The effects of this PR will only be seen once the nixos-unstable channel updates, since its pre-built version of the tooling is used for CI.

## Things done

- [x] Tests updated
  - [x] Test to ensure that new packages using `callPackage` but not using `pkgs/by-name` throw an error
  - [x] Test to ensure that a package moved out of `pkgs/by-name` throws an error
  - [x] Test to ensure that new packages using an alternate `callPackage` doesn't give an error.
- [x] Tested on the entirety of Nixpkgs
  - [x] Ensured okay performance (about 25 single-core seconds on my machine)
- [x] Tidy code
- [x] Clean history

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/275539
base-commit: b313472dc75e3a946a18a677274db54a9fb7a309
