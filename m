From: "ejstrunz" <ejstrunz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] cider-2: rename to cider-3, and add darwin support
Date: Tue, 27 May 2025 22:01:39 +0000
Message-ID: <411545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411545
X-GitHub-Login: ejstrunz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have added platform support for `aarch64-darwin` and `x86_64-darwin`. I've tested on my M2 Macbook Pro, and made sure nothing broke on my `x86_64-linux` desktop. Unfortunately (fortunately?), I don't have an x86_64
darwin machine to test with.

As far as I can tell, the binaries for Cider 2.x don't seem to be available from official sources anymore (i.e. https://cidercollective.itch.io/cider and the new https://taproom.cider.sh/). Here's the bigger picture:
- Currently, we have `cider` for Cider 1.x and, confusingly, `cider-2` for Cider 3.x(!) as of https://github.com/NixOS/nixpkgs/commit/0022af40b966ca0d843e1a7c51c484c67d3aa37f. This is why I've renamed the package in this PR, which would leave us with `cider`  and `cider-3`.
- I don't think it makes sense to have `cider`, `cider-2` and `cider-3`, since I don't see any reason to be using Cider 2.x.
- However, Cider 1.x is more interesting because [it is open source](https://github.com/ciderapp/Cider/tree/v1.6.3), so I think `cider` should stick around in some form, but it probably shouldn't be the main package.

A naive solution would be to rename the open source Cider 1.x to `cider-1`, so that _this_ package can take over as `cider`. Naturally, this would be a breaking change, especially since `cider-2`/`cider-3` relies on `requireFile`!

I'm not exactly well-seasoned in nixpkgs procedure, how bad would this be? If it can't be backported, would this be okay for 25.11?

Alternatively we could have something like `cider-old`/`cider-free` and `cider-new`/`cider-unfree`? I'm not a big fan of that, but usage of `cider` would simply fail as a missing package, forcing the user to consciously choose what they really want.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [x] `sandbox = true`
- [ ] ~~Tested, as applicable:~~ (None applicable)
  - ~~[NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))~~
  - ~~and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)~~
  - ~~or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)~~
  - ~~made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages~~
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [Nixpkgs 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes/rl-2511.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/doc/manual/release-notes/rl-2505.section.md) Nixpkgs Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking. **TODO: Waiting for feedback on the package name situation...**
- [NixOS 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2511.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) NixOS Release notes)
  - [ ] ~~(Module updates) Added a release notes entry if the change is significant~~
  - [ ] ~~(Module addition) Added a release notes entry if adding a new NixOS module~~
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/411545
base-commit: 0d247fe769abfebf533a5f292c1c183790baa185
