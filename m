From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib.filesystem.packagesFromDirectoryRecursive: refactor
Date: Thu, 28 Nov 2024 20:08:36 +0000
Message-ID: <359941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359941
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Refactor `lib.filesystem.packagesFromDirectoryRecursive` (no functional change)

- Shrink the function's code by ~2/3rd :tada:
- Centralize the logic classifying files/directories of interest, which was spread between `directoryEntryIsPackage` and `directoryEntryToAttrPair`.  I find it much easier to reason about, as a result.
- Replace a composition of `mapAttrs'` and `filterAttrs` with `concatMapAttrs`.
- Simplify future improvements, such as creating nested scopes for subdirs, or ignoring unsupported files.
  I wrote this as a prelude to supporting nested scopes.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- [x] Tested with `nix-instantiate --eval --strict lib/tests/misc.nix`
- [x] Tested compilation of all packages that depend on this change using `nixpkgs-review`
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/359941
base-commit: 02d838abb98e6e8495e4b5c9be546603fdc40fa8
