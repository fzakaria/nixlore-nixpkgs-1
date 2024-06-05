From: "JManch" <JManch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] darkman: 1.5.4 -> 2.0.1
Date: Wed, 05 Jun 2024 15:54:57 +0000
Message-ID: <317486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317486
X-GitHub-Login: JManch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes #317206

[Changelog](https://gitlab.com/WhyNotHugo/darkman/-/blob/main/CHANGELOG.md)

## 2.0.0

- **BREAKING** Exit with an error if the configuration file has unknown fields.
- **BREAKING** Geoclue integration is now disabled by default. To retain the
  previous behaviour, explicitly enable it in the configuration file.
- **BREAKING** Go version 1.18 is now required to build.
- **BREAKING** The deprecated `darkmanctl` alias is gone. Use `darkman` instead.
- Don't print usage output if an error occurs. Only show it if the provided
  arguments are invalid. This was a bug, and made reading error output extremely
  unintuitive.
- Miscellaneous improvements to example scripts.
- Various documentation improvements, including docs for `portals.conf`.
- Dropped hardening rules for the systemd service. This doesn't realistically
  add much security but interferes with several common configurations.
- Switch back from `flaggy` to `cobra`. The latter has fixed the issues that we
  had in the past, and can also generate shell completions.
- Shell completions are now included for `bash`, `fish` and `zsh`.
- Add a `check` command to verify if a configuration file is valid.
- Add a `--ready-fd` flag to `darkman run`. This prints `\n` to a given file
  descriptor once the service has reached its ready state. This enables service
  managers to ascertain when darkman is ready to receive connections. At this
  point, it is safe to start dependant services.
- Add a custom xdg-desktop-portal setting to determine if darkman is being used
  to retrieve settings.
- Darkman will exit with an error if configured to use geoclue and connecting to
  geoclue falis.

## 2.0.1

- Fix initial location not being applied properly.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/317486
base-commit: c3982eb242e209ac7e8106e8334f92ef5e1f2a21
