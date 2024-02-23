From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/18] Better `pkgs/by-name` errors, minor fixes and improvements
Date: Fri, 23 Feb 2024 01:29:02 +0000
Message-ID: <290743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290743
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

This is a bit of a random assortment of `pkgs/by-name` improvements:
- Better errors in many cases. In particular errors when a package in `pkgs/by-name` is overridden with a manual definition in `all-packages.nix`, but it's not of the expected form.
- A more spaced-out error formatting for some errors (could do all in the future)
- A minor false negative fix, for when a package in `pkgs/by-name` is overridden with a `callPackage` whose first argument is not a path. This also makes the code easier to understand.
- A low-hanging performance improvement by running the check on two cores, which should shave around 25 seconds from CI.
- Indications about whether the PR would break master, fixes master, or doesn't affect it when merged. This should make sure that we don't run into cases like https://github.com/NixOS/nixpkgs/issues/289649 again. This essentially re-implements https://github.com/NixOS/nixpkgs/pull/257735, but now in Rust

I fully admit that the code isn't the best, but I've been getting side-tracked trying to improve it for like 2 days :upside_down_face: 

This relates to https://github.com/NixOS/nixpkgs-check-by-name/issues/6, more is needed to address that, probably just more docs, but that can be done separately

This work is sponsored by [Antithesis](https://antithesis.com/) :sparkles:

## Things done

- [x] Updated/added tests

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/290743
base-commit: 0cbf7464eb6ed6edc6a0acd90a3530220f7b35ea
