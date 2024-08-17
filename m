From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [24.05] cudnn: Fix referring to deprecated alias
Date: Sat, 17 Aug 2024 15:26:45 +0000
Message-ID: <335400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335400
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Similar to commit

    ae5074ef cudaPackages: fix an annoying warning caused by alias

CC @wrvsrx @niklaskorz @drupol from https://github.com/NixOS/nixpkgs/pull/316594

Can be verified with:

    NIX_ABORT_ON_WARN=true NIXPKGS_ALLOW_UNFREE=1 NIX_PATH=nixpkgs=. nix-instantiate -A cudaPackages.cudnn

Without this change, it prints
```
trace: warning: cudaPackages.autoAddDriverRunpath is deprecated, use pkgs.autoAddDriverRunpath instead
```
for `cudnn` and any package that depends on it.

Not necessary on `master` because commit https://github.com/NixOS/nixpkgs/pull/331017/commits/bb429ba52d3b1a99c20dd0a67af1e5868500cdaf already removed the alias in PR:

* #331017

## Things done

- [x] Eval-only change.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/335400
base-commit: 21e62d319aeb1a3e262a8379302b75959ae7c2c1
