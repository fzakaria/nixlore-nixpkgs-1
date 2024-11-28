From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] mpvScripts: Use `lib.packagesFromDirectoryRecursive`
Date: Thu, 28 Nov 2024 15:19:35 +0000
Message-ID: <359866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359866
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In `mpvScripts`:
- replace manually-enumerated drvs (in `default.nix`) with [`lib.packagesFromDirectoryRecursive`] automation
  - rename `scripts/default.nix` to `scripts.nix` so it isn't included in the directory, avoiding infinite recursion in `mpvScripts.default.default...` ;
  - add compatibility aliases for drvs which `packagesFromDirectoryRecursive` grouped into a single attrset ;
- rename the new `mpvScript.mpv` attrset to `mpvScripts.builtins`.

Open questions:
- [ ] Do we keep those aliases “forever” ?  (We don't need to answer the question immediately, as compat. aliases should be kept for at least a year IMO)
  In many cases, the grouping is not relevant for users, as the scripts are not functionally-related.  On the other hand, selecting `occivink.seekTo` is not much more work than `seekTo`, and this spares us some maintenance work.
- [ ] Is `mpvScripts.builtins` an appropriate name ?  I'm not particularly attached to it, at least, but couldn't think of anything more descriptive (for an attrset containing tools from `${mpv.src}/TOOLS/lua`)

[`lib.packagesFromDirectoryRecursive`]: https://noogle.dev/f/lib/filesystem/packagesFromDirectoryRecursive

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- [x] Tested [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/359866
base-commit: a04f8743c79181522067bac025431890923b3da1
