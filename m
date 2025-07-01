From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nexusmods-app: run tests in a passthru
Date: Tue, 01 Jul 2025 10:35:24 +0000
Message-ID: <421459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421459
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Avoid running `dotnet test` in the main package:
- The test-suite is slow
- Some tests fail intermittently
- The package is often uncached; especially the unfree variant

Instead, we can enable tests in a `passthru.tests` override.

This shouldn't mean we don't try to fix/disable intermittent of otherwise flaky tests; we still want `nexusmods-app.tests` to be reliable. But it means that end-users will not be affected if we don't achieve this.

Hypothetically, if we ever get to a position where we are confident the tests are reliable and consistent, we could consider using `doCheck = !unfree` in the main package. That way tests will run as part of the main build for the free package (which gets cached) but will be skipped on the unfree package (which users have to build themselves).

As discussed [on matrix](https://matrix.to/#/!bxVOQwsVoHhZcmNDGw:nixos.org/$mKjBmgksKqBd7SzYxKxVo4RZS2R9rdj4QBD-Pzw9QjA?via=nixos.org&via=matrix.org&via=nixos.dev) with @corngood.

This _kinda_ fixes https://github.com/NixOS/nixpkgs/issues/420121, in that test crashes will no longer cause a build failure. Even though this doesn't address the underlying issue.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
- [ ] Tested, as applicable:
  - [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [Nixpkgs 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes/rl-2511.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/doc/manual/release-notes/rl-2505.section.md) Nixpkgs Release notes)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other contributing documentation in corresponding paths.

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/421459
base-commit: 3be6f8d3ae3e81532811318752c1305850350d41
