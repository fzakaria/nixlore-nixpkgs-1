From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] workflows/check-by-name: Pin nixpkgs-check-by-name tool
Date: Tue, 16 Jan 2024 18:48:01 +0000
Message-ID: <281374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281374
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [!important]
> This needs to be merged quickly because https://github.com/NixOS/nixpkgs/pull/275539 will take effect in like a day and would break master! See https://github.com/NixOS/nixpkgs/pull/281390

## Description of changes

Before this, the tool for CI would update when nixos-unstable updated, which is kind of terrible because you don't know when it happens, and it might break master.

In fact, the tooling _right now_ has a serious bug and shouldn't be used! See https://github.com/NixOS/nixpkgs/pull/281390 for details and a fix.

This PR addresses this by _pinning_ the tooling in Nixpkgs itself.

Updating the tooling now requires two PRs:
- The first PR to update the tooling source
- (wait for Hydra to build and publish it in nixos-unstable)
- The second PR to update the pinned tooling

In turn you know exactly when the changes are going to take effect.

This change however has additional benefits:
- It makes CI more reproducible, because it doesn't depend on the state of nixos-unstable anymore
- Updates to the tooling can be tested with the workflow itself, because PRs that update the pinned tool will be tested on the updated version
- CI gets a sizable speed boost, because there's no need to download and evaluate a channel anymore
- It makes it more realistic to move the source of the tool into a separate repository
- It removes the brittle branch-specific logic that was previously needed to ensure that release branches use their own version of the tooling.

## Things done

- Ran `./update-pinned-tool.sh` successfully
- Ran `./run-local.sh master` successfully

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/281374
base-commit: 74831a221d1482f5757f1eca86c0789b40f28c36
