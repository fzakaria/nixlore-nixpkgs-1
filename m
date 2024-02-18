From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Reapply "openobserve: 0.7.2 -> 0.8.1"
Date: Sun, 18 Feb 2024 13:24:48 +0000
Message-ID: <289751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289751
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

This reapplies https://github.com/NixOS/nixpkgs/pull/289522, which originally broke the `pkgs/by-name` check on master,
so it was reverted in https://github.com/NixOS/nixpkgs/pull/289655.

This reapplies the original commits and makes sure that the `pkgs/by-name` check works by moving it out of `pkgs/by-name`.

`pkgs/by-name` is [limited to `pkgs.callPackage`](https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name#limitations). See [here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test/nixpkgs-check-by-name/README.md#validity-checks) for the detailed list of checks. It using `pkgs.callPackage` is a hard requirement, though it can easily be confusing with the "soft" [ratchet checks](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test/nixpkgs-check-by-name/README.md#ratchet-checks), which wouldn't break master.

I fully admit that the errors for `pkgs/by-name` should be better to avoid such situations. I'll improve the error reporting for the `pkgs/by-name` check next week to improve this, see https://github.com/NixOS/nixpkgs-check-by-name/issues/6 for updates. It's really not great that this has delayed a security fix.

Ping @risicle @happysalada @adisbladis @mweinelt 

## Things done

- [x] Checked that the package instantiates.

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/289751
base-commit: 1d21cbff6b9e7816b5daf8840129b075bef617a3
