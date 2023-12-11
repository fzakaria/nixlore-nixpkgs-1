From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pkgs/README: recommend lockfiles are fetched rather than vendored
Date: Mon, 11 Dec 2023 06:41:26 +0000
Message-ID: <273487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273487
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

The amount of lockfiles vendored in nixpkgs is growing, and at a high pace considering that a single PR may [add to the tune of 14k LOC](https://github.com/NixOS/nixpkgs/pull/271034). Some lockfile vendoring is unavoidable with the current tooling, but much of it can be moved out of nixpkgs.

Lockfiles that are not parsed at eval time (i.e. not cargoLock) can be fetched remotely. Contributors can either A) create an upstream PR and `fetchpatch` the lockfile or get it merged, or B) create a gist and `fetchurl` it if upstream does/can not accept contributions.

I try to champion the use of the [review templates](https://github.com/NixOS/nixpkgs/tree/master/pkgs#reviewing-contributions) in my work, and while its use is [not yet wide spread](https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+%22source+is+fetched+using+the+appropriate+function%22+) I believe it is a great place to codeify the standard we strive for in nixpkgs contributions. Hence this PR.

Pros:

* The nixpkgs tarball will become smaller
* The workload is widely shared, rather than carried by few who deeply care for this issue

Cons:

* More difficult to `grep` for vulnerable dependencies.
* No lockfile diff during review.
* Higher burden on contributors to find a suitable lockfile host and upload it.
  * Should we codeify a recommended file hosts? Can we tailor and self-host one for nixpkgs?

## Things done

- Built on platform(s)
  - [ ] x86_64-linux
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
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/273487
base-commit: e97b3e4186bcadf0ef1b6be22b8558eab1cdeb5d
