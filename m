From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Partially revert "build(deps): bump cachix/install-nix-action from 26 to 27"
Date: Tue, 23 Jul 2024 15:38:25 +0000
Message-ID: <329436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329436
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

This partially reverts https://github.com/NixOS/nixpkgs/pull/313109 because it's causing failures on master: https://github.com/NixOS/nixpkgs/actions/runs/10061768002/job/27812623186?pr=329433

```
I/O error:  Failed to get the definition info for attribute acl: In /home/runner/work/nixpkgs/nixpkgs/pkgs/stdenv/linux/default.nix, attribute parent node is not an attribute path node: NODE_INHERIT@28432..28603
```

The reason is because the pkgs/by-name check doesn't work for newer Nix versions yet, see https://github.com/NixOS/nixpkgs-check-by-name/issues/78

It's not enough to look at CI when updating GitHub workflows that trigger on `pull_request_target`, because they use the workflow file from the base branch, not the PR branch. Ping @Artturin @mweinelt 

- [x] Tested that this makes it work: https://github.com/infinisil/nixpkgs/pull/2

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/329436
base-commit: c755861181b982b522aed4eaabeeb4fdd9377a1b
