From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] `lib.fileset.gitTracked`: Support out-of-tree builds
Date: Wed, 13 Dec 2023 04:52:51 +0000
Message-ID: <273893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273893
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [!Note]
> This PR depended on https://github.com/NixOS/nixpkgs/pull/273883, now merged.
> Originally it also depended on https://github.com/NixOS/nixpkgs/pull/273884, but not anymore.

## Description of changes

This adds out-of-tree support for `lib.fileset.gitTracked`, where the repository is fetched using a method that already removes files not tracked by Git, such as `builtins.fetchGit`, `pkgs.fetchgit` or GitHub tarballs.

It works by falling back to importing the entire path if:
- The path is in a nix store path
- There's no `.git` directory

This fixes https://github.com/NixOS/nixpkgs/issues/269283.

This work is sponsored by [Antithesis](https://antithesis.com/) :sparkles:

## Things done
- [x] Tidy code
- [x] Design/contributor documentation
- [x] User documentation
- [x] Tests

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/273893
base-commit: cf47b9a5c0bd33901014cee1178d206646997711
