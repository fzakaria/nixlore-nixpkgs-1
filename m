From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lightning-terminal: init at 0.14.1-alpha
Date: Tue, 18 Feb 2025 18:24:44 +0000
Message-ID: <383162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383162
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resume the packaging effort of [lightning-terminal](https://github.com/lightninglabs/lightning-terminal) done by @HannahMR in https://github.com/NixOS/nixpkgs/pull/302886

This PR enables to build:
- `bin/litcli`, executable command-line interface to connect to `litd`
- `bin/litd`, executable of the Lightning Terminal Daemon (this PR does not introduce a related NixOS service),
- in `passthru.lightning-app`, a Javascript app.

## Things done
- [X] Move `app` to its own `app` output: `nix -L build -f . --no-allow-import-from-derivation lightning-terminal.app`.
- [X] Vendor-in `app/package.json` and use `offlineCache` for `lightning-app` to no longer use [Import From Derivation](#ssec-import-from-derivation), which is not allowed in Nixpkgs.
- [X] Apply `nixfmt-rfc-style`: `nix run -f . nixfmt-rfc-style pkgs/by-name/li/lightning-terminal/package.nix`
- [X] Update to `lightning-terminal-0.14.1-alpha`
- [X] Add `versionCheckHook`
- [X] Set `ldflags` using `git` and `go.mod`
- [X] Remove unused dependencies
- [X] Use `litcli` instead of `litd` as `meta.mainProgram`
- [X] Add `meta.changelog`
- [X] Remove final dot in `meta.description`
- [X] Move executables to bin/ instead of ./
- [X] Move package to `pkgs/by-name/` instead of `pkgs/applications/blockchains/lightning-terminal/default.nix`

- Built on platform(s)
  - [X] x86_64-linux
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
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/383162
base-commit: 2abedfc19400b48fd0d5bd03c7018052b3b97a59
