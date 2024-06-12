From: "feathecutie" <feathecutie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] misskey: init at 2024.5.0 & nixos/misskey: init module
Date: Wed, 12 Jun 2024 16:51:13 +0000
Message-ID: <319348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319348
X-GitHub-Login: feathecutie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

This adds the Misskey blogging platform by providing a package and accompanying NixOS module.

Source code: https://github.com/misskey-dev/misskey
Homepage: https://misskey-hub.net/en/

This PR is largely inspired by https://github.com/NixOS/nixpkgs/pull/296697.

### TODO / Nice to have:

- [x] Add the ability to pass secrets via files that are read at runtime.
  - Currently only for `settings.{db.pass,redis.pass,meilisearch.apiKey}`.
- [x] Correctly type all config options in the NixOS module, as there aren't that many.
  - Created typed options with defaults for the most important options, while leaving the rest freeform.
- [x] Split out the config options that affect PostgreSQL/Redis/Nginx/Caddy instead of reading them from the untyped `settings` field.
  - Not split out from settings, but all relevant fields are properly typed now.
- [x] Assert the `settings` to be in a state where Misskey doesn't crash at runtime, e.g. when certain options are `null`.
  - All relevant fields have proper types and defaults and can't be null.
- [x] Automatically configure SSL for Nginx (I never used Nginx before).
  - [ ] Potentially detect if SSL is even necessary by checking if `settings.url` starts with `https://` or `http://`. This seems quite error prone, so a seperate toggle for SSL in nginx might make sense. Luckily, Caddy handles this automatically based on the URL type.
  - [ ] Alternative: Remove the option for auto-configuring a Nginx reverse proxy and let the user set it up completely themselves. This seems less ergonomic, but would leave the specifics of setting up SSL (among other things) to the user.

Feedback is welcome for any of the remaining (or even completed) TODOs.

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
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) (or backporting [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) and [24.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [x] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/319348
base-commit: 3f40c5c9877e86c59deaee22d6739232c705c86b
