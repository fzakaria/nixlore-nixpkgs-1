From: "chewblacka" <chewblacka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] electrum: update.nix, download files to temp folder and add update for tests hash
Date: Tue, 19 Mar 2024 14:50:49 +0000
Message-ID: <297199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297199
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes
Motivation for changes:

- `update.nix` for `electrum` currently pollutes the nixpkgs git directory with it's downloaded files, which then have to be manually removed before committing. They should really be downloaded to a temp folder.

- `update.nix` currently only updates the hash for the `.tar.gz` downloaded from `electrum.org` and not the tests hash. I've manually added a few lines to the `update.nix` script to do this automatically. To make this easier I created a new variable in `default.nix` called `githash` to contain the hash for the git repo. This can now be easily updated using sed. I had to remove the `postFetch` lines from `tests` which were meant to delete everything from the git download except the `tests` folder. This is because these lines change the hash value nix computes, so there is no easy way of pre-computing the hash programatically in the update script. To compensate for this I changed the line ` cp -ar "${tests}" $sourceRoot/tests` to  `cp -ar "${tests}/tests" $sourceRoot/tests`. Incidentally this line can be replaced with `ln -s "${tests}/tests" $sourceRoot/tests` which also seems to work (contrary to the comment in `default.nix`), but I've left it as the former for now since they are equivalent.

Interested in feedback. I'm happy to add / remove comments to the files (if needed for future maintenance) and / or rename variables if more appropriate names are warranted.

### To test changes
To test the `update.nix` script revert `...electrum/default.nix` to version `4.5.3` by manually changing the following lines:
```
16: version = "4.5.3";
45: githash = "sha256-+iVqp7tOdIoVVKDEQoU4/YWTOGX/72fD5e1OCWd7DH0=";
61: hash = "sha256-kej0msc7SB+51ad5xZrT8MMEY5rfYOGqum6RO1gBH5s=";
```
Then run `nix-update -u electrum` in the root of your nixpkgs git folder. It should revert the above back to `4.5.4` along with it's associated hashes. Also all downloaded files should now get created in a temp folder instead of the nixpkgs git folder.

If all is well it should return the message `No changes detected, skipping remaining steps` since by "updating" we are just reverting the file to it's prior commit state. Obviously in an actual update this message wouldn't be displayed.

Finally test that the updated file actually builds with `nix-build -A electrum`.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) (or backporting [23.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md) and [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/297199
base-commit: 66e2e75c671f9a674a28d340e59a0157efb6f905
