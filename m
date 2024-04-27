From: "CaptainJawZ" <CaptainJawZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] shiori: 1.5.5 -> 1.7.0
Date: Sat, 27 Apr 2024 02:43:52 +0000
Message-ID: <307123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307123
X-GitHub-Login: CaptainJawZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Added myself as a maintainer and updated to 1.6.2 (coincidentally 1.6.3 came out some hours ago, but it requires a go version not yet on the nixpkgs)

A lot of changes have happened between 1.5.5 and this newer release. Mainly the ability to setup environment variables to connect to postgres / mysql.

as version 1.6.0 is the one with the most changes, I link to that changelog as well:
https://github.com/go-shiori/shiori/releases/tag/v1.6.0
https://github.com/go-shiori/shiori/releases/tag/v1.6.2

This change required to modify the service module as well key changes include:
- changed the exec line so it uses the new "server" mode, "serve" is now deprecated
- created an option to include httpSecretKey, which setups the environment variable that keeps the session from invalidating with every restart.
- created an option for databaseUrl, which allows the user to connect shiori with an existing postgres/mysql database (tested with postgres, but I don't see why it wouldn't work with mysql). This change required one of the hardening functions to be disabled, otherwise unix sockets were disabled, the socket is only exposed depending on if this setting was set, and on the contents of the connection string.

Noting that I thought it would be better to let the user decide how they form their connection string, instead of forcing that last option to be an enum and connect using the recommended string, this way the user can connect to remote databases, docker databases, using passwords, etc.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) (or backporting [23.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md) and [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) Release notes)
  - [x] (Package updates) Added a release notes entry if the change is major or breaking
  - [x] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/307123
base-commit: e9620c8c258ed6ccda5ff80fbd254624060ce953
