From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] check-by-name/run-local.sh: Make it usable for non-CI platforms
Date: Tue, 16 Jan 2024 22:11:22 +0000
Message-ID: <281407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281407
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Since https://github.com/NixOS/nixpkgs/pull/281374, the nixpkgs-check-by-name tooling is pinned to a specific /nix/store path to avoid having to evaluate Nixpkgs in CI.

The same path is used for local runs, but that doesn't actually work when you're trying to run it on a platform different from CI:

```
$ ./pkgs/tests/nixpkgs-check-by-name/scripts/run-local.sh master 
Running nixpkgs-check-by-name..
/tmp/tmp.kynXWxE3nr/tool/bin/nixpkgs-check-by-name: line 3: /nix/store/qlls5ca8q88qpyygg9ddi60gl1nmvpij-nixpkgs-check-by-name/bin/.nixpkgs-check-by-name-wrapped:
  cannot execute binary file: Exec format error
/tmp/tmp.kynXWxE3nr/tool/bin/nixpkgs-check-by-name: line 3: /nix/store/qlls5ca8q88qpyygg9ddi60gl1nmvpij-nixpkgs-check-by-name/bin/.nixpkgs-check-by-name-wrapped:
  Undefined error: 0
```

This PR makes it work by being clearer about platforms and making local runs check out the correct Nixpkgs to evaluate the tool from.

## Things done

- [x] Ran `run-local.sh master` successfully on `x86_64-linux` and `aarch64-darwin`
- [x] Ran `update-pinned-tool.sh` for the new format.

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/281407
base-commit: a48d8eafc6bc99800f0599027f0d3b12e3d41e34
