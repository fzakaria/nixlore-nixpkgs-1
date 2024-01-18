From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Enable enforcement of `pkgs/by-name` for new packages (by updating the pinned version)
Date: Thu, 18 Jan 2024 17:54:27 +0000
Message-ID: <281835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281835
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Context

This is the final follow-up to https://github.com/NixOS/nixpkgs/pull/275539, which has much more context. At the time of that PR, the changes were supposed to be automatically used in the next channel update, but after discovering a problem (https://github.com/NixOS/nixpkgs/pull/281390), I quickly changed how this works in https://github.com/NixOS/nixpkgs/pull/281374: Now one needs to manually update the pinned version of the tooling before it ends up getting used in CI.

## Description of changes

This is the first PR that updates the pinned tooling. This is done by running `update-pinned-tool.sh`.

Immediately following the merge of this PR, all CI runs against `master` will start to enforce `pkgs/by-name` for new packages.

Note that CI will test the new tooling right inside this PR itself as well, so if CI is green, this should be good to merge.

## Things done
- Confirmed that CI for this very PR uses the new tooling and succeeds
  - https://github.com/NixOS/nixpkgs/actions/runs/7574031596/job/20627512813?pr=281835
- Checked that PRs adding new packages not to `pkgs/by-name` fail:
  - https://github.com/tweag/nixpkgs/pull/82

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/281835
base-commit: 3df632c2fba47c5d477f498b02add5c7aa2126f3
