From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Yarn2nix-moretea is GPL-3.0 licensed, should be MIT
Date: Tue, 13 Aug 2024 01:07:09 +0000
Message-ID: <334267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334267
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug


## Problem

All expressions in nixpkgs are supposed to be MIT licensed, but `yarn2nix-moretea` is licensed under GPL-3.0.

[yarn2nix-moretea](https://github.com/nix-community/yarn2nix) as an externally developed project under different licensing terms that we use for nixpkgs.
It was merged into nixpgks in https://github.com/NixOS/nixpkgs/pull/108138 without the license being changed to MIT or a compatible license.

## Impact

Every package using `mkYarnPackage` is using improperly licensed expressions, which at the time of writing looks to be a bit more than 25 packages.

## Solution

I have two proposed solutions, neither of which are particularly appealing:

1. Re-license `yarn2nix-moretea` under MIT

This would require assembling relicensing signatures from all existing yarn2nix authors which include both contributors when it was in nix-community & in nixpkgs.
It's gonna take some time and keep us in license non-compliance in the mean time.

2. Drop `yarn2nix`, migrate packages to something else

The newly added [yarnBuildHook](https://github.com/NixOS/nixpkgs/pull/318015) looks like a good contender as pointed out by @SuperSandro2000 in chat.

## CC
CCing authors and other relevant parties
- @zimbatm
- @moretea
- @lassulus

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/334267
