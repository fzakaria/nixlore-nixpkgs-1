From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.pytest-asyncio_0_21: 0.21.1 -> 0.21.2
Date: Tue, 16 Jul 2024 23:46:30 +0000
Message-ID: <327762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327762
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Changelog: https://github.com/pytest-dev/pytest-asyncio/releases/tag/v0.21.2
Changes: https://github.com/pytest-dev/pytest-asyncio/compare/v0.21.1...v0.21.2

Includes a backport for pytest >= 8.2.0 compatibility.

Tests for Python package `asyncua` currently [fail for Python 3.11](https://hydra.nixos.org/build/264340299) since the update of pytest 8.1.1 -> 8.2.2 (b9976c7c5447). The backport provided by pytest-asyncio 0.21.2 fixes the issue.

Note: asyncua still fails for Python 3.12, but it is an upstream issue. Also it is currently [incompatible](https://github.com/pytest-dev/pytest-asyncio/issues/706#issuecomment-1859260562) with pytest-asyncio 0.23.x, so for the moment it must continue to use the pinned 0.21.x branch of pytest-asyncio.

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
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) (or backporting [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) and [24.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- python312Packages.magic-wormhole-mailbox-server
- python312Packages.magic-wormhole-mailbox-server.dist
- python312Packages.magic-wormhole-transit-relay
- python312Packages.magic-wormhole-transit-relay.dist

  6 packages failed to build:

- opcua-client-gui
- opcua-client-gui.dist
- python312Packages.asyncua
- python312Packages.asyncua.dist
- python312Packages.opcua-widgets
- python312Packages.opcua-widgets.dist

  61 packages built:

- authentik
- buildbot
- buildbot-full
- buildbot-ui
- buildbot-worker
- buildbot-worker.dist
- buildbot.dist
- gnome-keysign
- gnome-keysign.dist
- home-assistant-component-tests.knx
- magic-wormhole (python312Packages.magic-wormhole)
- magic-wormhole.dist (python312Packages.magic-wormhole.dist)
- paperless-ngx
- python311Packages.asyncua
- python311Packages.asyncua.dist
- python311Packages.autobahn
- python311Packages.autobahn.dist
- python311Packages.channels
- python311Packages.channels-redis
- python311Packages.channels-redis.dist
- python311Packages.channels.dist
- python311Packages.daphne
- python311Packages.daphne.dist
- python311Packages.labgrid
- python311Packages.labgrid.dist
- python311Packages.magic-wormhole
- python311Packages.magic-wormhole-mailbox-server
- python311Packages.magic-wormhole-mailbox-server.dist
- python311Packages.magic-wormhole-transit-relay
- python311Packages.magic-wormhole-transit-relay.dist
- python311Packages.magic-wormhole.dist
- python311Packages.opcua-widgets
- python311Packages.opcua-widgets.dist
- python311Packages.pytest-asyncio_0_21
- python311Packages.pytest-asyncio_0_21.dist
- python311Packages.pytest-asyncio_0_21.testout
- python311Packages.strawberry-graphql
- python311Packages.strawberry-graphql.dist
- python311Packages.xknx
- python311Packages.xknx.dist
- python312Packages.autobahn
- python312Packages.autobahn.dist
- python312Packages.channels
- python312Packages.channels-redis
- python312Packages.channels-redis.dist
- python312Packages.channels.dist
- python312Packages.daphne
- python312Packages.daphne.dist
- python312Packages.labgrid
- python312Packages.labgrid.dist
- python312Packages.pytest-asyncio_0_21
- python312Packages.pytest-asyncio_0_21.dist
- python312Packages.pytest-asyncio_0_21.testout
- python312Packages.strawberry-graphql
- python312Packages.strawberry-graphql.dist
- python312Packages.xknx
- python312Packages.xknx.dist
- tahoe-lafs
- tahoe-lafs.dist
- tahoe-lafs.doc
- tahoe-lafs.info

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/327762
base-commit: 034f3eec9b56e2fa22ee77f67403310c202ed398
