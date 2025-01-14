From: "omares" <omares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] scrypted: init at 0.127.0
Date: Tue, 14 Jan 2025 23:24:42 +0000
Message-ID: <373883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373883
X-GitHub-Login: omares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Init [scrypted](https://github.com/koush/scrypted) package and service at version 0.126.0

This resolves https://github.com/NixOS/nixpkgs/issues/220494

The installation procedure is based on [Scrypted's Docker file](https://github.com/koush/scrypted/blob/main/install/docker/Dockerfile.full). I have omitted the generic installation of the graphical or TPU drivers, as I believe the user knows best what is needed for their case.

I provided a custom build hook to skip the NPM rebuild phase, as it fails due to issues with `node-addon-api`.
See https://github.com/NixOS/nixpkgs/issues/372605.
The inability to build the `@scrypted/node-pty` NPM package prevents scrypted's terminal feature from functioning, while all other features remain available. Though I don't view this as a downside, as terminal access through a Node app could be considered a security risk. Regardless, it would be great to resolve the build problem - if possible.

During a dummy setup of scrypted locally, I am able to install plugins and see camera streams.

I would appreciate it if someone else could also run the test checks for building and running the package, as this is my first proper contribution.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [x] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [25.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md). (at least i hope so :))

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/373883
base-commit: bd41ef4c2a35eecef55431d8763985133fd636e5
