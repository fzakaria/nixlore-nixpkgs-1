From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] nixos/test-driver: improve error reporting and assertions
Date: Tue, 18 Mar 2025 15:45:49 +0000
Message-ID: <390996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390996
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This essentially does the following things (and I'd recommend to review commit-by-commit):

* add `t` as instance of `unittest.TestCase` to write assertions in the style of `t.assertEqual` etc.. This has the benefit that we get proper reporting for assertion failures for free in contrast to an empty `AssertionError`.

  I considered using pytest before, but this requires messing around with its internals and probably even touching the `ast` and we already came to the conclusion in #345948 that we don't really want to have this in our framework.

  I'm considering to create a feature-request to pytest for a reasonable entry-point, but I'm not too optimistic about this.

  The name `t` is chosen as shorthand since the assertion methods are already kinda verbose and having something like `tester.assertEqual()` feels quite annoying to type. Happy to discuss other names, though ;)

* Create a new exception class-structure that - when caught - only prints stack frames in the `testScript` (this indicates a test failure, not a bug in the framework, so the frames from the framework are just visual noise) and prefixes the error with `!!! ` (in red) so that it's easier to spot what the interesting lines are between the other logs.

* Switched to the `ipython` integration of `ptpython` for interaction: this handles `sys.exit` properly and thus also fixes #180089 (and doesn't cause an exit on failing `machine.succeed` on this branch).

* Added a `machine: ` prefix to the log message indicating a finished subtest.

Thank you @bew for working on this together!

Example:
![2025-03-18_16h48m47s_screenshot](https://github.com/user-attachments/assets/76440791-8c2a-4654-8bcf-7a9e0e610efc)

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
GitHub: https://github.com/NixOS/nixpkgs/pull/390996
base-commit: 18ef349e05de35157aa0cc567e3b8402ce86f4d7
