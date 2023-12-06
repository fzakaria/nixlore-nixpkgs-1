From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/10] tests.nixpkgs-check-by-name: Implement gradual empty arg check migration
Date: Wed, 06 Dec 2023 02:30:02 +0000
Message-ID: <272395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272395
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Context

This is part of the plan to migrate all packages to `pkgs/by-name` as detailed in https://github.com/NixOS/nixpkgs/issues/258650.

In https://github.com/NixOS/nixpkgs/pull/256792 I implemented support for the `nixpkgs-check-by-name` tool to complain when there's an unnecessary definition in `all-packages.nix` with an empty second argument like
```nix
foo = ../by-name/fo/foo/package.nix { };
```
However this was never enabled in CI with `--version v1`.
While at least in master there's no package where this applies, this is a perfect test case to make sure the tool can increase strictness over time without causing master breakages, as further detailed in https://github.com/NixOS/nixpkgs/issues/256788.

After thinking about it for too long, I realised that this is actually pretty easy to do after the changes in https://github.com/NixOS/nixpkgs/pull/261939 and https://github.com/NixOS/nixpkgs/pull/257735.

## Changes

- The `--version` flag is removed again, it was never used in CI, and it's not part of the public interface, so this is fine
- The `--base <NIXPKGS>` flag is introduced, allowing the tool to check against granular regressions. For the empty argument check this means that existing empty arguments can stay, but new ones can't be introduced.

## Example

If the base Nixpkgs has
```nix
# all-packages.nix
{
  foo = callPackage ../by-name/fo/foo/package.nix {
    withGui = true;
  };
}
```
And the main Nixpkgs has
```nix
# all-packages.nix
{
  foo = callPackage ../by-name/fo/foo/package.nix { };
}
```
Then the check fails because of the empty argument check.

But if you go the other way, the check succeeds!

## Implications

While this isn't very useful for the empty argument check specifically, the same approach can be used to also ensure that all new packages using `callPackage` use `pkgs/by-name`.

This means that we can have incremental (and automated!) PRs to do the migration, without worrying about the base branch always introducing new violations!

## Things done

- [x] Tidy code
- [x] Updated documentation
- [x] Added tests

## Follow-up PR

Once the new tooling version propagates to the nixos-unstable channel, update CI to pass the `--base` flag.

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/272395
base-commit: b29ed109fc69cb1548f3f1d6c5ec09974f5afab2
