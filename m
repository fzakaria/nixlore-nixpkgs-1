From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "lib.types.attrsWith: remove failing test"
Date: Mon, 17 Feb 2025 15:21:14 +0000
Message-ID: <382856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382856
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit ce8f304bb68f88be5e32975c3299f2e16abe05c0.

The problem was simply a typo (nestedTypes.elemType -> type.nestedTypes.elemType) ! And CI didn't run for lib in the orginal PR which is why it didn't get caught.

This leads the way for PRs like https://github.com/NixOS/nixpkgs/pull/382848 and https://github.com/NixOS/nixpkgs/pull/375084 to also introduce similar tests.

## Things done

- [x] Ran `nix-build lib/tests/release.nix`

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/382856
base-commit: eedabef03a69de6a12271ad74aa597920b343b33
