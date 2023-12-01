From: "nessdoor" <nessdoor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/13] nixosTests.sourcehut: implement proper integration testing
Date: Fri, 01 Dec 2023 00:16:14 +0000
Message-ID: <271324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271324
X-GitHub-Login: nessdoor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Background
During the review process of #245394, it turned out that large parts of the Sourcehut module have been left to rot due to the (apparently) small size of both its user base and the subset of functionalities that most users actually deploy, in addition to the relatively unstable nature of the Sourcehut software, which can take a considerable amount of maintenance effort in order to be kept on track with upstream changes.

Excluding a sudden rise in popularity of NixOS-deployed Sourcehut instances, this slow drift into functional decay can only be combated through the effective use of automated integration testing, which can quickly point maintainers at breakages following version bumps in either the Sourcehut package set or of the modules the Sourcehut module depends on.

To make matters worse, the Sourcehut module is very complex to understand and refactor, due to the considerable amount of changes introduced over time and the distributed nature of the services it manages. This, in turn, leads to a very challenging review process, which can stall critical PRs for a very long time and quickly exhaust the energy of reviewers.

Proper integration testing is critical to lower this maintenance and reviewing burden, as it enables quick feedback even to large multi-module refactoring efforts and gives reviewers some confidence that the changes being introduced do not break any existing functionality.

## Description of changes
The current integration tests targeting the Sourcehut module are very limited, as they only verify that services come up at boot and that web servers responds to `GET` requests. Not only that, they also just verify three services (`meta`, `git` and part of `builds`), while the list of Sourcehut services is far longer than that.

This PR introduces the basis on which to build better integration tests for the entire module, based on both scripted interaction with the Web front-end and direct querying of the service APIs, as anticipated in #267538. The current objective is to fully test the interaction of the two core components that most people seem to be using: `meta` and `git`. Nonetheless, we also aim at laying the infrastructure necessary to extend the battery of tests, as more sub-modules get updated and refactored over time. The final goal is that of achieving very high inter-service integration testing coverage, complete with webhooks and other notification mechanisms, through a series of subsequent contributions.

### Draft
This PR will begin as a draft, as all the necessary work has not been completed, yet. The decision to "go public" before completion is because this is a somewhat large undertaking, and it is, therefore, very important to de-duplicate effort, signal to the community that things are moving and, hopefully, attract some helping hands along the way.

The draft status will be lifted as soon as the stated objective (`meta` and `git` integrated testing) will be reached within acceptable margins.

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
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) (or backporting [23.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md) and [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

### Priorities

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/271324
base-commit: 78720c40b5dcf6daa4682ae7aa4b498af61985ab
