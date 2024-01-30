From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] tests.nixpkgs-check-by-name: Syntactic `callPackage` detection and allow new package variants
Date: Tue, 30 Jan 2024 20:48:05 +0000
Message-ID: <285089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285089
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

This fixes a false positive with the `pkgs/by-name` CI check, where it thinks that a new package defined using `callPackage` is introduced, but it's really just something that happens to use `callPackage` underneath.

This caused the check to mistakenly fail for at least these PRs:
- https://github.com/NixOS/nixpkgs/pull/256115
- https://github.com/NixOS/nixpkgs/pull/278607
- https://github.com/NixOS/nixpkgs/pull/282929
- https://github.com/NixOS/nixpkgs/pull/284591
- https://github.com/NixOS/nixpkgs/pull/284602
- https://github.com/NixOS/nixpkgs/pull/286267
- https://github.com/NixOS/nixpkgs/pull/285681

The fix is very involved, because the new code parses the file where each attribute is defined (usually `all-packages.nix`) and syntactically checks whether its definition location is of the form `<attr> = callPackage <file> <arg>`.

The nice thing about this is that this pretty much this code has to be written anyways in order to do the [automated migration](https://github.com/NixOS/nixpkgs/pull/211832).

Furthermore, the last commit fixes another small problem that causes the check to fail for https://github.com/NixOS/nixpkgs/pull/284964, since the same code is touched for these fixes.

Best reviewed commit-by-commit

This work is sponsored by [Antithesis](https://antithesis.com/) and [Tweag](https://www.tweag.io/) :sparkles:

## Things done

- Added tests for the changed/added code
- Added comments and documentation to the changed/added code

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/285089
base-commit: 18559625bceca9f7d3af88b05e237f25efa9b947
