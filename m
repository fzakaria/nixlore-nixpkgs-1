From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] haskellPackages.cabal2nix-unstable: 2025-03-03 -> 2025-04-01
Date: Sun, 06 Apr 2025 09:41:41 +0000
Message-ID: <396521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396521
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Motivation: to get https://github.com/NixOS/cabal2nix/pull/652 in here.

Had to fix the position of `nixfmt` in the `regnerate-hackage-packages.sh` script as well - I only ran `--fast` the first time and didn't notice `hackage2nix` would run a second time later.

The last commit fixing `postgresql-libpq-pkgconfig` in `pkgsStatic` can currently not be tested on this branch, because it relies on a commit on staging, so things will start to work once we merge haskell-updates. Putting this here, because it's related to `libpq` as well.

Most of the packages switched from postgresql to libpq appear to be marked broken anyway, so to a certain degree this is only cosmetic...

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/396521
base-commit: 542eabea2b601375c88cb41f50c943b6f52c1d3f
