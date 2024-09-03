From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Update k3s packages and init v1.31.0
Date: Tue, 03 Sep 2024 14:54:00 +0000
Message-ID: <339264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339264
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

This updates/initializes all k3s releases that are not end of life to the most recent version. The ryantm bot has problems to update packages, the previously used Go version for [1.28.x](https://r.ryantm.com/log/k3s_1_28/2024-08-31.log) and [1.29.x](https://r.ryantm.com/log/k3s_1_29/2024-09-02.log) didn't work, he hasn't tried in a while for [1.30.x](https://r.ryantm.com/log/k3s_1_30/) (probably due to the `k3s` alias?) and I'm not too sure yet why it fails for [k3s](https://r.ryantm.com/log/k3s/2024-08-28.log) (probably also because it's an alias?). However, I will come back to this when I have time as I think it would take a lot of work from our hands.

I'm not sure whether these should be backported, following the [versioning docs](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/cluster/k3s/docs/VERSIONING.md) `1.28` and `1.29` shouldn't be on 24.05 anyway and `1.28` will reach end of life on 2024-10-28. Do you think  it would be fine to only backport `1.30` to `24.05`?

Releases:

https://github.com/k3s-io/k3s/releases/tag/v1.28.13%2Bk3s1
https://github.com/k3s-io/k3s/releases/tag/v1.29.8%2Bk3s1
https://github.com/k3s-io/k3s/releases/tag/v1.30.4%2Bk3s1
https://github.com/k3s-io/k3s/releases/tag/v1.31.0%2Bk3s1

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
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) (or backporting [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) and [24.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

@NixOS/k3s

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/339264
base-commit: 7269a546e10604ce3f675112bf2bc6ee4519972b
