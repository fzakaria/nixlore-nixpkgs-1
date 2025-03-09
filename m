From: "ninofaivre" <ninofaivre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/2]_nixos/paperless:_Update_PrivateNetwork_in_case_of_u?= =?utf-8?q?sing_SQLite_for_pa=E2=80=A6?=
Date: Sun, 09 Mar 2025 11:19:29 +0000
Message-ID: <388414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388414
X-GitHub-Login: ninofaivre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

…perless-scheduler & paperless-consumer

When [services.paperless.database.createLocally](https://github.com/NixOS/nixpkgs/blob/0a661d37339d9a7a189ed22b88a577e5e77b8604/nixos/modules/services/misc/paperless.nix#L256) is set to false (the [default](https://github.com/NixOS/nixpkgs/blob/0a661d37339d9a7a189ed22b88a577e5e77b8604/nixos/modules/services/misc/paperless.nix#L258)) **and** services.paperless.settings.PAPERLESS_DBHOST is not set, Paperless uses SQLite ([see](https://docs.paperless-ngx.com/configuration/\#PAPERLESS_DBHOST)). Currently, from the commit fe0b1ecf0a05895cee6b2ffd93ea9b8741e77c51, [systemd.services.paperless-consumer.serviceConfig.PrivateNetwork](https://github.com/NixOS/nixpkgs/blob/0a661d37339d9a7a189ed22b88a577e5e77b8604/nixos/modules/services/misc/paperless.nix#L424) & [systemd.services.paperless-scheduler.serviceConfig.PrivateNetwork](https://github.com/NixOS/nixpkgs/blob/0a661d37339d9a7a189ed22b88a577e5e77b8604/nixos/modules/services/misc/paperless.nix#L345), are set to false if services.paperless.database.createLocally is not set to true. However, I think it should be set to true if services.paperless.settings.PAPERLESS_DBHOST is not set because I don't think the network is needed for SQLite.

Just a thought :

Maybe it would be even better to check for the presence of a starting '/' in or the absence of PAPERLESS_DBHOST to determine if the database is either SQLite or a local database ? This way PrivateNetwork would be set to true if the user decides to handle a local database themselves (without using database.createLocally).
```(cfg.settings ? PAPERLESS_DBHOST == false) or (lib.hasPrefix "/" cfg.settings.PAPERLESS_DBHOST)``` could do the trick (would not even need to check for cfg.database.createLocally because this sets service.paperless.settings.PAPERLESS_DBHOST to postgres path).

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
  - [x] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/388414
base-commit: 7cb61ebae7e7b48199b9d8243c29eb3b894fb39f
