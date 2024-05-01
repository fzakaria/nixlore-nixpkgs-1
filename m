From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] vmagent: build from victoriametrics derivation
Date: Wed, 01 May 2024 13:12:25 +0000
Message-ID: <308271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308271
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

fixes #306253

Main goal is to avoid having 2 definitions for building for the same repository (see linked issue).

This PR migrates the building of the client tool vmagent to the victoriametrics  package.
This deduplicates the code base on our side as upstream is maintaining and building everything from the same code base (so its a mono repo with different subpackages).

Beside just to split out vmagent, i tried to build up all logical packages that make sense to me, to that people can override the package easily to optimize the derivation size if needed.

One has now
1. the timeseries server
2. vmagent as pushing service
3. alterting tools
4. vmauth as HTTP proxy in case one wants to use authentication for the timeseries server
5. the backup tools to backup the timeseries
6. vmctl which is used to migrate between timeseries (vm to vm, but also from other servers to vm)
7. logging server

A pure minimal server then could just enable the `withServer` and disable everything else.
I personally switched my VM server for testing to just use `withServer` and `withVmAuth` (and `withVmAgent` to be able to push metrics to itself), beside that every other thing is disabled as i am not using it and it seems to run fine.
The said package is ~76MiB large.
The full package victoriametrics is about 162 MiB.
Vmagent by itself is be about 53 MiB (which we are migrating here and is about the same like the old).

I did check the functionality of the reduces package by looking at logs and verifying that my Grafana (with vm-datasource installed) is still able to query the data.
Vmagent is deployed to all my machines, checked the log on those also.

As the vmagent package had different maintainers listed, i migrated everyone to the victoriametrics package.
Please let me know if you disagree with that action @NULLx76 @leona-ya

~~As the action should be transparent for user of the vmagent package, i dont see a requirement to create a release note here.~~
I added a release note entry as Victoria metrics no longer provides vmagent by default as suggested in the PR comments.

In addition, i also added myself as a maintainer.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/308271
base-commit: e0ba5d6aaf27ed0deb1ad168bd151a6fd23634f1
