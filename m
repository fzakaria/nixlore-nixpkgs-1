From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] `lib.callPackageWith`: Use abort again instead of throw and fix evaluation errors caused by it
Date: Thu, 04 Jan 2024 21:01:08 +0000
Message-ID: <278777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278777
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

In https://github.com/NixOS/nixpkgs/pull/269356 by @amjoseph-nixpkgs (but really the split-off https://github.com/NixOS/nixpkgs/pull/271123 by @Mic92), `lib.callPackageWith` was switched from an `abort` to a `throw`, which can be caught with `builtins.tryEval`. Because the ofborg evaluation gracefully handles evaluation failures that can be caught, this meant that all `lib.callPackageWith` errors weren't being guarded against by CI anymore, making CI succeed when it really shouldn't have.

This especially affected evaluation with `allowAliases = false`, which triggers the `callPackageWith` error when aliases are used.

Affected merged PRs are:
- https://github.com/NixOS/nixpkgs/pull/276112
- https://github.com/NixOS/nixpkgs/pull/272997
- https://github.com/NixOS/nixpkgs/pull/278560
- https://github.com/NixOS/nixpkgs/pull/167670
- https://github.com/NixOS/nixpkgs/pull/267247
- https://github.com/NixOS/nixpkgs/pull/275882

There may be more PRs in the pipeline that would fail on master.

@jtojnar already made a fix for one evaluation failure in https://github.com/NixOS/nixpkgs/pull/278744. This PR fixes the remaining errors and uses `abort` again to prevent against future breakages.

In particular `nix-build pkgs/test/release` continues succeeding with this PR.

Ping @lilyinstarlight

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/278777
base-commit: 40830f825335d4f5400a5337e9139fe43113a69e
