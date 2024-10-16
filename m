From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] dashy-ui: init at 3.1.1-unstable-2024-07-14
Date: Wed, 16 Oct 2024 21:54:11 +0000
Message-ID: <349149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349149
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

Added a new package, `dashy-ui`. This builds [Dashy](https://dashy.to/), an "...open source, highly customizable, easy to use, privacy-respecting dashboard app." as a static web app (using the new yarnHooks system) as described in the documentation ([1](https://dashy.to/docs/deployment#build-from-source), [2](https://dashy.to/docs/deployment#hosting-with-cdn), [3](https://dashy.to/docs/deployment#cdn--cloud-deploy)).

The NixOS module overrides the package with settings (written in nix) which are serialized to YAML upon build, and subsequently checked using the config validator provided by upstream. Due to the yarn offline cache, the full build dependencies must be downloaded prior to config validation.
Due to an issue which has been fixed upstream (but not yet included in a release), the `dashy-ui` package was initialized at [0b1af9d](https://github.com/Lissy93/dashy/tree/0b1af9db483f80323e782e7834da2a337393e111); the closest commit to a full release which contained the necessary fix.

- Built on platform(s)
  - [X] x86_64-linux [^1]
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
- [24.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) (or backporting [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) and [24.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [X] (Module addition) Added a release notes entry if adding a new NixOS module
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc
[^1]: Against nixpkgs `4f807e8940284ad7925ebd0a0993d2a1791acb2f`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/349149
base-commit: ec1f3c7390dec2e0bcb052d9eae902426a5f6397
