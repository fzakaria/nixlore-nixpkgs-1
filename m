From: "rollf" <rollf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] programs.nextflow: init
Date: Sun, 27 Apr 2025 20:39:01 +0000
Message-ID: <402358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402358
X-GitHub-Login: rollf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR adds a new module `programs.nextflow`. This modules installs `nextflow` (the package) and - crucially - allows to run an unpatched version of Nextflow (the software). This is achieved by using `services.envfs.enable = true;` which solves all `/bin/bash`-doesn't-exist problems with Nextflow. I had tried to solve the problem upstream but that did not work. A good summary about that journey is found [here](https://github.com/nextflow-io/nextflow/pull/5696#issuecomment-2607740437).

Fixes https://github.com/NixOS/nixpkgs/issues/350183 but patching needs to be removed from the package definition (as done here in this PR as of writing). The test suite has been updated to cover this scenario.

There are, however, alternatives to the proposal of this PR:

0) This PR here as is. Pro: Just works. Contra: Can't really install `nextflow` (the package) as is anymore on NixOS, one needs to use `programs.nextfow` (or have `services.envfs.enable = true;` set independently).

1) Instead of adding `programs.nextflow`, we might stick to the original patched-based approach. We could condense the upstream changes that I had suggested into a single patch which would allow us to run Nextflow as before but fixing the "tracing scenario" (see linked issue above). This is more pure (because we do not rely on the existence of `/bin/bash` as enabled by envfs) and also would allow people to install `nextflow` the package as is, i.e. without having to use `programs.nextflow`. OTOH, it would create maintenance burden, esp. when upstream changes (for example, if this upstream [PR](https://github.com/nextflow-io/nextflow/pull/5696) would get merged).

2) We could go back to the old approach of using `buildFHSEnv` (see for example here at [23.05](https://github.com/NixOS/nixpkgs/blob/nixos-23.05/pkgs/development/interpreters/nextflow/default.nix)). Here, no patching is needed and no envfs neither. I think this is the least favorable option because it would (again) prevent certain use case (ex: use `nextflow.overrideAttrs()` to pin a certain nextflow version).

<<< EDIT 2025-05-06 BEGIN <<<
3) Go back to the upstream project and try to convince them that `/usr/bin/env -S bash` is a thing. Though, there are numerous PR/issues already around that topic.
<<< EDIT 2025-05-06 END <<<

I am undecided between 0) and 1).

TODO if 0) gets chosen:
* [ ] Add release note about `program.nextflow`
* [ ] Somehow make people aware that they should not use `environment.systemPackages = [pkgs.nextflow];` but rather `programs.nextflow.enable = true;` instead. I don't know how to do this; I envision some kind of warning in the package definition itself.

TODO if 1) gets chosen:
* [ ] Re-apply patching (including changes so that the "tracing scenario" is covered
* [ ] Remove `programs.nextflow` again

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
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [25.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/402358
base-commit: fd1e5d95bfa6669d1e9000c90503e9828e070183
