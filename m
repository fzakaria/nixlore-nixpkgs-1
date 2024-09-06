From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/tests/dex-oidc: fix build
Date: Fri, 06 Sep 2024 10:08:54 +0000
Message-ID: <340042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340042
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- change way of getting approval code to parsing query parameter from redirect_url of login request
- add 2 minute timeouts to parts that can wait up to 15 minutes by default (timeout defaults to 900)

## Description of changes

Fixes build of `nixosTests.dex-oidc` (fails since `2022-10-07`):
https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.dex-oidc.x86_64-linux
https://hydra.nixos.org/build/271524163

Error log:
```text
Got state jaixewrwdfpfvsaunthemrc65
machine: must succeed: curl -fs 'localhost:8080/dex/auth/mock/login?back=&state=jaixewrwdfpfvsaunthemrc65' -d 'login=admin&password=password'
machine # [   18.881907] dex[1012]: time=2024-09-05T05:33:45.366Z level=INFO msg="login successful" connector_id=mock username="Kilgore Trout" preferred_username="" email=kilgore@kilgore.trout groups=[] request_id=90fbc233-7fbd-4eb3-8c8d-2af15af2d61c
(finished: must succeed: curl -fs 'localhost:8080/dex/auth/mock/login?back=&state=jaixewrwdfpfvsaunthemrc65' -d 'login=admin&password=password', in 0.08 seconds)
machine: must succeed: curl -fs localhost:8080/dex/approval?req=jaixewrwdfpfvsaunthemrc65 | sed -n 's/.*code=\(.*\)&amp;.*/\1/p'
machine: output: 
Test "Login" failed with error: "command `curl -fs localhost:8080/dex/approval?req=jaixewrwdfpfvsaunthemrc65 | sed -n 's/.*code=\(.*\)&amp;.*/\1/p'` failed (exit code 22)"
```
curl to `localhost:8080/dex/approval` returns 401
Could not find much upstream about how it is used now or why it changed.

Listed test maintainer:
@Flakebi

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
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) (or backporting [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) and [24.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/340042
base-commit: 645018b0c4515c0a49bafbad350877e9fe6ce29c
