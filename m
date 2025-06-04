From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nixos/getaddrinfo: init
Date: Wed, 04 Jun 2025 17:28:22 +0000
Message-ID: <413986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413986
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Introduce a new NixOS module `networking.getaddrinfo` to allow declarative configuration of `/etc/gai.conf`, which controls address selection behavior for `getaddrinfo(3)` as defined in RFC 3484 and RFC 6724.

### TODO:
 - [x] add a nixosTest for this module

### Background

The GNU C Library (glibc) uses [/etc/gai.conf](https://sourceware.org/git?p=glibc.git;a=blob;f=nss/getaddrinfo.c;h=6726ace6fdabdaaa64cd73f004b7ae3282e33c28;hb=HEAD#l1721) to override default address sorting preferences when resolving hostnames. These preferences are crucial in dual-stack environments (IPv4 + IPv6), where connection choices can affect latency, reachability, and policy compliance.

Per the [gai.conf(5)](https://man7.org/linux/man-pages/man5/gai.conf.5.html) and [RFC 3484 §2.1](https://datatracker.ietf.org/doc/html/rfc3484#section-2.1), the address selection process considers:
- Precedence values (to prefer e.g. native IPv6 over 6to4),
- Scope and label rules (for local site routing preferences),
- And optional runtime reloading (`reload` directive).

### Implement

This module:
- Is enabled by default on glibc systems.
- Exposes three customizable tables: `label`, `precedence`, and `scopev4`.
- Skips generation if all tables are `null` (thus deferring to glibc's defaults).

### References
- RFC 3484: Default Address Selection for Internet Protocol Version 6 (IPv6)
  https://datatracker.ietf.org/doc/html/rfc3484
- RFC 6724: Updated Default Address Selection for IPv6
  https://datatracker.ietf.org/doc/html/rfc6724
- man 5 gai.conf: https://man7.org/linux/man-pages/man5/gai.conf.5.html
- man 3 getaddrinfo: https://man7.org/linux/man-pages/man3/getaddrinfo.3.html

----------

## Things done

- Built on platform(s)
  - [ ] x86_64-linux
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
- [Nixpkgs 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes/rl-2511.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/doc/manual/release-notes/rl-2505.section.md) Nixpkgs Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
- [NixOS 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2511.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) NixOS Release notes)
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [x] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/413986
base-commit: 8a2b1ea115f696904d5b8e2960867adc0f697426
