From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] idris2Packages.pack: fix runtime building of Idris2 versions
Date: Sat, 07 Dec 2024 00:01:29 +0000
Message-ID: <362622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362622
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was pointed out to me by someone trying to use Pack that you quickly hit problems at runtime given Pack's desire to build specific versions of the Idris2 compiler for itself -- these problems are fixed by making sure Pack has Idris2's requirements in its PATH/C_INCLUDE_PATH at runtime. We don't explicitly reference the `idris2` derivation's `nativeBuildInputs` because Pack doesn't need e.g. `makeWrapper` at runtime to build Idris2.

## Things done

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- idris2Packages.pack

### `x86_64-linux`

  :white_check_mark: 1 package built:

- idris2Packages.pack

---

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/362622
base-commit: a01ee2f7f3e0f33f6738b6f49d24d3653a415682
