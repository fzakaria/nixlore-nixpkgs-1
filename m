From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] runInLinuxVM: refactor structuredAttrs support, fix disko
Date: Sat, 30 Nov 2024 12:56:50 +0000
Message-ID: <360413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360413
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In #354535 we fixed runInLinuxVM with structuredAttrs. However, this broke some out of tree users, e.g. disko: https://github.com/nix-community/disko/issues/900.

In this series of commits I'm going through the structuredAttrs support for runInLinuxVM step-by-step again. After some cleanups and improvements, I decided to change the approach a bit. To make `.attrs.sh` available in stage2, we mounted the `/build` folder instead of only `/tmp/xchg` in #354535. I'm reverting back to `/tmp/xchg` here and instead am copying the attrs files into that folder as well.

This makes cases like disko work, which:
- create their own TMPDIR: https://github.com/nix-community/disko/blob/b71e3faca99b40fb801f03fd950fbefbbba691a4/lib/make-disk-image.nix#L144-L146
- and override the `saved-env` file in that directory anyway: https://github.com/nix-community/disko/blob/b71e3faca99b40fb801f03fd950fbefbbba691a4/lib/make-disk-image.nix#L204

This was previously not picked up anymore after changing the folder to `/build`.

Could you test / confirm that this branch fixes it for you, @iFreilicht?

cc @Ma27

Resolves #359782

## Things done

- Built on platform(s)
  - [x] x86_64-linux:
    - nix-build pkgs/build-support/vm/test.nix -A buildStructuredAttrsHelloInVM -A buildHelloInVM
    - nix-build -A apptainer.tests.image-hello-cowsay
    - nix-build -A nixosTests.systemd-boot
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [25.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/360413
base-commit: 4e0999e058f1e25673eb1a8024f9953e1d1da11f
