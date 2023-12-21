From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] `lib.converge`: Deprecate
Date: Thu, 21 Dec 2023 02:26:18 +0000
Message-ID: <275760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275760
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [!warning]
> This PR depends on https://github.com/NixOS/nixpkgs/pull/275753

## Description of changes

`lib.converge` is inefficient, there's always better approaches:
- If you used it with `filterAttrsRecursive`, see use `filterAttrsRecursiveBottomUp` instead, introduced in https://github.com/NixOS/nixpkgs/pull/275753.
- If you used it compute a closure of packages, use [`builtins.genericClosure`](https://nixos.org/manual/nix/stable/language/builtins.html#builtins-genericClosure) instead.

This PR deprecates the function.

## Things done

- [x] Removed all instances of `lib.converge` from Nixpkgs
- [x] Checked that the changes give the same result

This work is sponsored by [Antithesis](https://antithesis.com/) :sparkles:

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/275760
base-commit: 2c8899c9a8ea381c702c49d97a509e0f730f5041
