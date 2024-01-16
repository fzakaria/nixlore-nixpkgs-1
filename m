From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] tests.nixpkgs-check-by-name: Fix for aliases to packages in `pkgs/by-name` and better testing
Date: Tue, 16 Jan 2024 20:35:08 +0000
Message-ID: <281390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281390
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Context
In https://github.com/NixOS/nixpkgs/pull/275539 I made an oversight which shows itself when you run the tool on the current Nixpkgs:

```
❯ nix-build -A tests.nixpkgs-check-by-name
/nix/store/k7wwnxbrb2r05g5pw7hxw71gg1gls1dr-nixpkgs-check-by-name
❯ result/bin/nixpkgs-check-by-name --base . .
pkgs.NSPlist: This attribute is defined using `_internalCallByNamePackageFile`, which is an internal function not intended for manual use.
[...]
pkgs.uclibc: This attribute is defined using `_internalCallByNamePackageFile`, which is an internal function not intended for manual use.
pkgs.win-virtio: This attribute is defined using `_internalCallByNamePackageFile`, which is an internal function not intended for manual use.
Validation failed, see above errors
```

See https://github.com/NixOS/nixpkgs/pull/281374 to prevent the broken tooling from being used on master, that should be merged fairly soon before the nixos-unstable channel updates in like a day.

## The problem

The problem is that there's some detection logic that makes sure the [internal `_internalCallByNamePackageFile` attribute](https://github.com/NixOS/nixpkgs/blob/5df0c94c5ed9c4b9664d63047f2f3a7f93c0bb43/pkgs/top-level/by-name-overlay.nix#L49-L55) isn't used by packages.

If such a top-level attribute that's not in `pkgs/by-name` was detected to use this, an error is thrown. However, the detection logic can't distinguish between aliases and non-aliases.

So it gives errors even for aliases to packages defined in `pkgs/by-name`, e.g.
https://github.com/NixOS/nixpkgs/blob/5df0c94c5ed9c4b9664d63047f2f3a7f93c0bb43/pkgs/top-level/aliases.nix#L1099
https://github.com/NixOS/nixpkgs/blob/5df0c94c5ed9c4b9664d63047f2f3a7f93c0bb43/pkgs/top-level/all-packages.nix#L28854

## The solution

It would be non-trivial to improve the detection logic, so instead this PR just changes the tool to not give an error in these cases.

Furthermore, a `passthru.tests` is added, addressing https://github.com/NixOS/nixpkgs/issues/256789 and preventing future such problems. It should be triggered automatically after ofborg finishes evaluation of a PR with a `tests.nixpkgs-check-by-name: ...` commit.

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/281390
base-commit: 5df0c94c5ed9c4b9664d63047f2f3a7f93c0bb43
