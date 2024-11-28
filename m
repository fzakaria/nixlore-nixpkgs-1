From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/18] lib.packagesFromDirectoryRecursive: use explicit recursion, support nested scopes
Date: Thu, 28 Nov 2024 21:56:05 +0000
Message-ID: <359984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359984
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Follow-up on #359941

- ~~Extend `lib.filesystem.packagesFromDirectoryRecursive` with support for explicit recursion.~~
- ~~Add an example showing how to use `recurseIntoDirectory`.~~
- [x] Update `packagesFromDirectoryRecursive` to create nested scopes for each (sub)directory (not just the top-level one) when `newScope` is given.
- ~~Apply `recurseIntoAttrs` by default when recursing into a directory.~~ (Deferred to follow-up PR)
- [x] Add a test using scopes for `packagesFromDirectoryRecursive`, ensuring:
  - packages can depend on other packages in the same scope *and* in ancestor scopes (the scope's parent or grandparent) ;
  - packages can have mutual dependencies.
- [x] Reject unknown parameters (breaking change!)

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Tested `nix-instantiate --eval --strict lib/tests/misc.nix`
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [x] [25.05 Release Note](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/359984
base-commit: d836dc6ebf98356c2369f48707da0e15779cc7d5
