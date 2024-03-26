From: "nicomem" <nicomem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] authelia: 4.37.5 -> 4.38.9
Date: Tue, 26 Mar 2024 21:32:13 +0000
Message-ID: <299309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299309
X-GitHub-Login: nicomem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Closes #296502

### Package Update
Updated manually using the `update.sh` script (but as said in #296502, the nixpkgs-update bot will probably not be able to automatically update it).

The 4.38.0 version has some big changes and some configuration depreciation, but simply by keeping my old configuration, everything seems to work fine (apart from the depreciation warnings).

Changelogs:
https://github.com/authelia/authelia/releases/tag/v4.38.0
https://github.com/authelia/authelia/releases/tag/v4.38.1
https://github.com/authelia/authelia/releases/tag/v4.38.2
https://github.com/authelia/authelia/releases/tag/v4.38.3
https://github.com/authelia/authelia/releases/tag/v4.38.4
https://github.com/authelia/authelia/releases/tag/v4.38.5
https://github.com/authelia/authelia/releases/tag/v4.38.6
https://github.com/authelia/authelia/releases/tag/v4.38.7
https://github.com/authelia/authelia/releases/tag/v4.38.8
https://github.com/authelia/authelia/releases/tag/v4.38.9

### Module Update

#### Removals
- Removed options `services.authelia.instances.<name>.settings.server.{host,port}`, and added `services.authelia.instances.<name>.settings.server.address`.

If any of the former options are used, an assertion will be triggered.

#### Other changes

- `services.authelia.instances.<name>.secrets.jwtSecretFile` now sets the `AUTHELIA_IDENTITY_VALIDATION_RESET_PASSWORD_JWT_SECRET_FILE` environment variable instead of `AUTHELIA_JWT_SECRET_FILE`
- `services.authelia.instances.<name>.secrets.oidcIssuerPrivateKeyFile` now creates a new YAML config file to set `identity_providers.oidc.key` using [templates](https://www.authelia.com/reference/guides/templating/)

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
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/299309
base-commit: 618a62a80d8c1f95d5a7f3ade89d3282c7f968c4
