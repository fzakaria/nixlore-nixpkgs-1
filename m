From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/syncthing: Add GUI password tests
Date: Tue, 25 Mar 2025 23:27:34 +0000
Message-ID: <393239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393239
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Requires: #290485

While reviewing and testing said PR I realized it would probably be good to actually have a nixos test to verify the password options are working correctly.

There are currently two tests, one for the method of setting the password directly that is currently in Nixpkgs, and then one for testing the new guiPasswordFile option being added in the PR mentioned above. With the existing nixpkgs method I am only setting the option to a plain text password, even though you can add a pre-hashed password, so you could say that is an area these tests don't cover but in practice I'm not sure if it makes much of a difference. These could all in theory be combined into a single test with multiple nodes, but I felt like one test per method was probably best, even though they do share most of their code. This could be changed if desired.

There is also a check to make sure the plain text version of the password doesn't appear in the final syncthing config but I'm not sure if that is strictly necessary, or if the check works properly. Not sure how to best test that.

To check if the password succeeded I check to see if `This Device` appears on screen, which is a part of the normal Syncthing web interface when you're authenticated. I did notice as well the window title also changes from `(unknown device) | Syncthing` to the hostname of the machine, which is a faster check, but I'm assuming that checking for "This Device" would be more robust?

You might be able to curl or query the config of syncthing via commands instead, which might be a better approach, but I wanted to check if the web interface was working properly with everything as well, so I'm just using the full xorg session for the test.

This is my first time writing NixOS tests, so any feedback or advice is appreciated.

Final sidenote: It might be worth moving the syncthing tests into their own folder, but I'm not sure if there's any specific criteria for which get their own folder or not, and that might fall outside the scope of this PR anyways.

Tagging test maintainers:
@chkno @Lassulus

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
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/393239
base-commit: 9fb758dd8edaa93f1d1a3fcd4ca558b967933463
