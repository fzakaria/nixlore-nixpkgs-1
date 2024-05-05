From: "atemp" <atemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] ddnet 18.1 -> 18.2 (plus one patch to workaround a libcurl problem)
Date: Sun, 05 May 2024 19:50:35 +0000
Message-ID: <309360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309360
X-GitHub-Login: atemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

https://ddnet.org/downloads/#18.2
https://github.com/ddnet/ddnet/compare/18.1...18.2

## Runtime libcurl problem and workaround

When testing if found out that there is a problem when comping 18.2 with the latest libcurl in NixOS unstable (8.7.1). This also happens if one builds 18.1 with this libcurl version.

The problem will lead to some libcurl downloads fail but not all. E.g. the flag status in ddnet server browser will not be updated anymore (easily testable by selecting a username with ddnet score 0 and pressing reload in server browser, flag status will stay the same - requires user with some solved maps to test).

Also there are some error messages in the log of the ddnet client, like:
```
2024-05-05 17:20:55 E http: https://master1.ddnet.org/ddnet/15/servers.json failed. libcurl error (23): 
```
I tracked it down and it seems that brotli is the problem. A very simple patch is added to this PR and will disable brotli for this release. ddnet works well with that path.

Sadly i can not fully reproduce this as the problem occurs with the ddnet master server which is not part of this package at all. So it is maybe a combination of the client and server libcurl versions and settings. I asked in ddnet discord bugs room, but no one had any idea.

A friend tested to compile ddnet on arch which uses libcurl 8.7.1 as well, no problems there.

Maybe anyone reading this PR got an idea what the problem might be. Also please advice if the patch is a solution clean enough to merge this or not .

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
GitHub: https://github.com/NixOS/nixpkgs/pull/309360
base-commit: 9208076626e57636dc866ec732186662bb4c04ce
