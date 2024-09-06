From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] peering-manager: fix runtime with pyixapi 0.2.3
Date: Fri, 06 Sep 2024 18:50:59 +0000
Message-ID: <340164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340164
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add patch from merged upstream commit fixing pyixapi 0.2.3 compatibility:
https://github.com/peering-manager/peering-manager/commit/ee558ff66e467412942559a8a92252e3fc009920

## Description of changes

Since `pyixapi` 0.2.3 some api inside returns datetime with timezone:
https://github.com/peering-manager/pyixapi/commit/9ed71da8af2588b428884f6d1c6c633f7eadc302
making `peering-manager` fail on trying to add timezone again with `make_aware`

Upstream commit fixing compatibility with it:
https://github.com/peering-manager/peering-manager/commit/ee558ff66e467412942559a8a92252e3fc009920
Could not use `fetchpatch` as patch does not apply cleanly because of other files there (`requirements.txt` and `poetry.lock`), removed diff from them and put it into file.

Fixes `nixosTests.peering-manager` (fails since `2024-03-21`):
https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.peering-manager.x86_64-linux
https://hydra.nixos.org/build/271509942

Error log:
```text
machine: must succeed: cd /nix/store/lkx78szb4cfglk5nrczvw1kjfzdj8ak8-peering-manager-1.8.3/opt/peering-manager ; peering-manager-manage test --no-input
...
machine # ======================================================================
machine # ERROR: test_dial (extras.tests.test_models.IXAPITest.test_dial)
machine # ----------------------------------------------------------------------
machine # Traceback (most recent call last):
machine #   File "/nix/store/pgb120fb7srbh418v4i2a70aq1w9dawd-python3-3.12.5/lib/python3.12/unittest/mock.py", line 1393, in patched
machine #     return func(*newargs, **newkeywargs)
machine #            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
machine #   File "/nix/store/lkx78szb4cfglk5nrczvw1kjfzdj8ak8-peering-manager-1.8.3/opt/peering-manager/extras/tests/test_models.py", line 72, in test_dial
machine #     a = self.ix_api.dial()
machine #         ^^^^^^^^^^^^^^^^^^
machine #   File "/nix/store/lkx78szb4cfglk5nrczvw1kjfzdj8ak8-peering-manager-1.8.3/opt/peering-manager/extras/models/ixapi.py", line 120, in dial
machine #     self.access_token_expiration = make_aware(api.access_token.expires_at)
machine #                                    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
machine #   File "/nix/store/0nvckmcabh7d4c1q762sjsmsywq79zl5-python3.12-django-4.2.15/lib/python3.12/site-packages/django/utils/timezone.py", line 291, in make_aware
machine #     raise ValueError("make_aware expects a naive datetime, got %s" % value)
machine # ValueError: make_aware expects a naive datetime, got 2100-01-28 11:05:14+00:00
...
machine # ----------------------------------------------------------------------
machine # Ran 821 tests in 32.311s
machine # 
machine # FAILED (errors=7, skipped=7)
```
test fails since `pyixapi` update to 0.2.3:
https://github.com/NixOS/nixpkgs/commit/555f832bd49318b1b571dc40b501dfdbf76f3dc4
(manual revert of update also fixes test)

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
GitHub: https://github.com/NixOS/nixpkgs/pull/340164
base-commit: ac3589740623d06a5fd87a61716a8beaf26d587e
