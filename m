From: "Nanotwerp" <Nanotwerp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] caddy: add support for compiling with Caddy modules (plugins)
Date: Fri, 07 Jun 2024 01:37:04 +0000
Message-ID: <317881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317881
X-GitHub-Login: Nanotwerp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes
Solves: https://github.com/NixOS/nixpkgs/issues/14671

This PR continues the work of @jpds in #259275 toward adding support for building `caddy` with Caddy modules (plugins). A few recommendations given in code reviews of the PR were used, along with its previous changes being rebased. The PR is split in three commits: one adding support for compiling `caddy` with plugins (`caddy-with-plugins`), one formatting it with `nixfmt-rfc-style`, and one adding its documentation to the `24.11` release notes.

To support the compilation of `caddy` with plugins, a `passthru` function named `withPlugins` has been added that takes in a list of attribute sets and a string as arguments (`caddyModules` and `vendorHash`, respectively), resulting in a `caddy-with-plugins` package. `caddyModules` is the list of attribute sets that represents a list of `caddy` plugins. The valid attributes for a plugin are `repo` and `version`. Adding plugins changes the `buildGoModule` `vendorHash` from that of vanilla `caddy`, so the string argument also named `vendorHash` is used to change the former hash for `caddy-with-plugins` .

The value of the `vendorHash` argument defaults to `lib.fakeHash`, which allows for one to find the correct hash by attempting to build `caddy.withPlugins [<attrset(s) of plugins>]` without setting the `vendorHash`. Using `caddy.withPlugins [<attrset(s) of plugins>]` on the result of overriding `caddy` with the correct `vendorHash` produces a `caddy-with-plugins` package, compiled with the inputted plugins.

Example:
  ```
  services.caddy = {
    enable = true;
    package = pkgs.caddy.withPlugins {
      caddyModules = [
        { repo = "github.com/corazawaf/coraza-caddy/v2"; version = "v2.0.0-rc.3"; }
        { repo = "github.com/caddyserver/cache-handler"; version = "v0.9.0"; }
        { repo = "github.com/mholt/caddy-ratelimit"; version = "2dc0d586f0b87e983757c403bc0929ddeb84a537"; }
      ];
      vendorHash = "<SHA256 hash>";
    };
  };
  ```
Adapted from Brendan Taylor's CoreDNS change in commit 95e66809debf42dbe1e4935fd31c8c275914d2eb.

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
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) (or backporting [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) and [24.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/317881
base-commit: 9be29d81eb48ac7eaece4a4afe91a25d620b3c3a
