From: "Lucus16" <Lucus16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] dockerTools.streamLayeredImage: Improve layer sharing for large images
Date: Mon, 11 Nov 2024 12:19:07 +0000
Message-ID: <355189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355189
X-GitHub-Login: Lucus16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At NixCon 2024, me and @yorickvp came up with a better algorithm for generating layered docker images, such that more sharing is possible when the number of derivations exceeds the layer limit. It works by choosing the largest derivations by nar size to form the base of the layers and then it includes anything that is only used transitively through one of those largest derivations in the same layer as the large derivation. Anything that is used separately in multiple layers gets turned into its own layer, based on the set of layers that use it.

I've made this new algorithm the default because it is designed to be a good default. Users can still customize layering by using a layering pipeline instead. From what I've heard so far, the algorithm works well in practice. Looking at the debug output of a docker container containing aider-chat also seems to yield a good spread of reusable layers:

https://gist.github.com/Lucus16/f0cf96c694bccf9c7c691c0b342fafc5

CC @roberth @LnL7 What do you think?

Test case with a large docker image:
```nix
{ pkgs ? import p/nixpkgs { } }:

pkgs.dockerTools.streamLayeredImage {
  name = "test-auto-layer";
  debug = true;
  contents = with pkgs; [ aider-chat ];
}
```
## Things done

- [x] Ran `nix-build -A dockerTools.tests.docker-tools`. This yielded one failure which I also observe on master, so it seems unrelated.
- [x] Ran `nix-build -A dockerTools.tests.docker-tools-overlay`
- Built on platform(s)
  - [ ] x86_64-linux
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
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/355189
base-commit: 4f9d598c549ba2aa13f64c3364141eb3dc5540a2
