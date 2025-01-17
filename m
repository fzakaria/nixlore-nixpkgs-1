From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] nixos/firezone: init module and packages
Date: Fri, 17 Jan 2025 21:47:24 +0000
Message-ID: <374647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374647
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR adds Firezone, described upstream as an "Enterprise-ready zero-trust access platform built on WireGuard". This is a fairly new VPN overlay networks solution similar to netbird / tailscale / etc. Since Firezone consists of quite a few components this PR adds multiple packages and modules.

Added packages:

- **firezone-gateway: init at 1.4.5**
- **firezone-headless-client: init at 1.4.4**
- **firezone-gui-client: init at 1.4.8**
- **firezone-relay: init at unstable-2025-03-15**
- **firezone-server: init at unstable-2025-03-15** (exposing 3 separate builds web, domain and api which run in an erlang cluster)

Things done:

- [x] Add server package
- [x] Add client packages
- [x] Add basic server module
  - [x] Freeform configuration
  - [x] Secrets via LoadCredentials
  - [x] Service hardening
  - [x] Basic Provisioning
  - [x] Groups Resource and Policy Provisioning
- [x] Client module
- [x] Gateway module
- [x] Relay module
- [x] Gui-client module for IPC service

The included nixos test ensures that the server starts correctly, the gateway, relay and client can connect successfully and that a client can reach a given resource through a gateway.

Before merging we might want to wait for new release tags for headless-client and gateway so we can drop the CA patches which were included upstream.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/374647
base-commit: 8b304f27b3be581ef6e30eeaef4c82abb3f21102
