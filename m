From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] copilot-language-server: add fhs version
Date: Wed, 26 Mar 2025 01:20:47 +0000
Message-ID: <393260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393260
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Solves issue #391730 and closes the PR #391748.

The main inspiration for the FHS environment were the vscode and zed-editor packages. An `fhs` passthru has been created and later referenced in `pkgs/top-level/all-packages.nix`.
I am not quite sure, if this is the correct of doing this, but it was the only reference I had.

This PR will provide an additional package `copilot-language-server-fhs`, which should solve the issue addressed in #391730. The "normal" package is kept, since it works on stable releases so far. It is possible, when `25.05` is released, that the normal package will break. The FHS package will then become the default one in the future.

I would be happy if someone could provide a better solution or a fix to the underlying problem. I guess it isn't packages correctly or the package needs additional information?

As for the PR #391748: using the auto patch hook breaks the binary and AFAIK it can't be fixed afterwards, which makes FHS environments the only solution.

If someone has the same problem as addressed in the issue, please test this PR and see if it solves your problem. Looking forward for your feedback.

**For those who have a merge/commit bit**: please only merge this PR after some testing has been done!

TODO:
- It would be nice to have a [`versionCheckHook`](https://nixos.org/manual/nixpkgs/stable/#versioncheckhook) too, but I am not sure if I should introduce this in this PR or make a separate one.

Ping: @wattmto @drupol @brianmcgillion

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
GitHub: https://github.com/NixOS/nixpkgs/pull/393260
base-commit: 8ecbe4aa375774ea3c9963f19469329735aa24eb
