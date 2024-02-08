From: "nazarewk" <nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] nixos/netbird: harden and extend options
Date: Thu, 08 Feb 2024 12:25:38 +0000
Message-ID: <287236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287236
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

I have recently extensively tested and fixed all features of Netbird in  [my own implementation](https://github.com/nazarewk-iac/nix-configs/blob/fb8bac011db7075b9c4f473ae4490a2ac727b29c/modules/networking/netbird/default.nix) of multi-instance Netbird installations.

While doing so I discovered another multi-instance implementation got merged into nixpkgs https://github.com/NixOS/nixpkgs/pull/246055 which is slightly different, but still a solid base to upstream the rest of my changes:
- running as ~~DynamicUser~~ it's own user with minimal set of permissions
	- it was there before, but was lacking some of capabilities,
- made some configurations situational
- add more *unmanaged* interface configurations
- quality of life improvements:
	- configure log level for each interface
	- optionally turn off starting during boot
	- `openFirewall` by default
	- add shortcuts/wrappers for each created instance

I think it's a pretty good time to upstream, because I will be extensively using it at work: just launched my first Colmena-managed NixOS into GCE.

There are plans to support multi-account connections on the same daemon in Q2/2024 (see [the slack message](https://netbirdio.slack.com/archives/C02KHAE8VLZ/p1706603733407369?thread_ts=1706566734.905759&cid=C02KHAE8VLZ)), but it's not known what shape it will take at all.

I decided to implement following significant changes:
- instances must specify a port they will be listening on as it doesn't make much sense to give an immediately conflicting default,
- aliased `tunnels` to `clients`, because a word `tunnel` does not exist in Netbird's nomenclature ([unlike some other VPNs](https://search.nixos.org/options?channel=23.11&from=0&size=50&sort=relevance&type=packages&query=tunnels)) and is pretty misleading. Also `clients.*` play nicely with my plan to implement a `server` in near future.
- skipped destructuring expressions  (eg: `{name, ...}: name` -> `client: client.name`) because they make the code very hard to follow and update with increased number of options,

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
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) (or backporting [23.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md) and [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/287236
base-commit: dfd6d59d31c55e6fd5645dcaeea04ee8a8271fa5
