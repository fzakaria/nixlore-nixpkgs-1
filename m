From: "jeslinmx" <jeslinmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] coredns: allow customizable plugin ordering
Date: Tue, 07 May 2024 07:30:13 +0000
Message-ID: <309763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309763
X-GitHub-Login: jeslinmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

`externalPlugins` currently has relatively limited control in ordering of plugins; it appends all external plugins to the end of the ordering, after built-in plugins. [According to upstream regarding plugins](https://github.com/coredns/coredns/blob/a7ed346585e30b99317d36e4d007b7b19a228ea5/plugin.cfg#L3-L5),
```
# Ordering is VERY important. Every plugin will feel the effects of all other
# plugin below (after) them during a request, but they must not care what plugin
# above them are doing.
```
I've added a `before` attribute for `externalPlugins` that allows the user to specify the name of an existing plugin; the plugin being described will be registered in `plugin.cfg` to run before the `before` plugin. For instance, in my use case, I need `coredns_omada` to run before `route53` (as is being done in the `coredns_omada` docker image):
```
externalPlugins = [
  {
    name = "omada";
    repo = "github.com/dougbw/coredns_omada";
    version = "v1.6.4";
    before = "route53";
  }
];
```
which results in
```
...
hosts:hosts
omada:github.com/dougbw/coredns_omada
route53:route53
azure:azure
...
```
which allows hosts within my network to be resolved with higher priority than those from various global, cloud-based, fallback etc. DNS resolvers.

If left unspecified, the plugin will be registered at the bottom of the ordering, maintaining the previous behaviour. Ordering of the `externalPlugins` list is important if multiple plugins are specified; as before, they are appended onto `plugin.cfg` in the order they appear in `externalPlugins`, but additionally now a plugin can reference another external plugin occurring earlier than it in the list as the `before` anchor.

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
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) (or backporting [23.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md) and [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/309763
base-commit: fa4bb2cdd20012e1484691d9cbc527f8bc330e0e
