From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tectonic: add online passthru.tests.biber-compatibility
Date: Wed, 03 Jan 2024 04:09:51 +0000
Message-ID: <278410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278410
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Implement the (LaTeX + biber) compile test for the tectonic package wrapped with biber.

- The test requires internet access to fetch Tectonic's web bundle on demand. This is achieved by (ab)using a [fixed-output derivation](https://nixos.org/manual/nix/unstable/language/advanced-attributes#adv-attr-outputHash), which is capable of internet access.
- The `tectonic.outPath` is included in the test package name. This ensures that it is always triggered for rebuild when the main derivation changes.

I do have a few concerns about doing this:
- How often will `tectonic.passthru.tests` be triggered by hydra? Every `staging-next` build would probably change tectonic's outPath, which will change the test's name according to this current design. I am not sure (1) whether this would trigger a test rebuild in hydra, and (2) if this happens, whether it would lead to too many test rebuilds. I don't want to accidentally DDoS the upstream server!
- The test is basically realized as a customized fetcher, just like `fetchurl`. Is that legal in nixpkgs?

This PR follows from discussions in https://github.com/NixOS/nixpkgs/pull/273740. Note, however, that this PR is independent of the previously discussed web-bundle-locking proposal (which I am also working on upstream, but independent of this PR).

**Update:**
- This PR is trivial to `nixpkgs-review` as it causes zero rebuild of the main packages.
- Ofborg happy on `x86_64-*` and `*-linux` [(log)](https://logs.ofborg.org/?key=nixos/nixpkgs.278410&attempt_id=cce08894-1fe7-4624-a1d5-63c190305f5c), still pending on [`aarch64-darwin`](https://github.com/NixOS/nixpkgs/pull/278410/checks?check_run_id=20114669738).

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [x] `sandbox = true`
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) (or backporting [23.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md) and [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/278410
base-commit: e6a7f3ef268900a9247fd7cdb507f53b0b439437
