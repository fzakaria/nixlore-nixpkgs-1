From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] guile-git: 0.9.0 -> 0.10.0, modernize
Date: Fri, 11 Jul 2025 21:09:06 +0000
Message-ID: <424430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424430
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Guix is broken because upstream expects `guile-git` 0.10.0 since https://codeberg.org/guix/guix/commit/7e90241586f0bde614df343c600f2b15e99b63fd (3 months ago!).

guix pull output
```scheme
Actualizando el canal 'guix' del repositorio Git en 'https://git.guix.gnu.org/guix.git'...
Backtrace:
In ice-9/boot-9.scm:
    724:2 19 (call-with-prompt _ _ #<procedure default-prompt-handle…>)
In ice-9/eval.scm:
    619:8 18 (_ #(#(#<directory (guile-user) 7f8f26f16c80>)))
In guix/ui.scm:
   2369:7 17 (run-guix . _)
  2332:10 16 (run-guix-command _ . _)
In ice-9/boot-9.scm:
  1755:12 15 (with-exception-handler _ _ #:unwind? _ # _)
  1749:15 14 (with-exception-handler #<procedure 7f8f1e7118a0 at ic…> …)
  1755:12 13 (with-exception-handler _ _ #:unwind? _ # _)
In guix/store.scm:
   690:37 12 (thunk)
In guix/status.scm:
    842:4 11 (call-with-status-report _ _)
In guix/store.scm:
   1354:3 10 (_)
   1331:8  9 (call-with-build-handler #<procedure 7f8f1e7497e0 at g…> …)
In guix/scripts/pull.scm:
   882:26  8 (_)
In guix/channels.scm:
   570:23  7 (latest-channel-instances #<store-connection 256.100 7…> …)
   428:18  6 (latest-channel-instance #<store-connection 256.100 7f…> …)
In guix/git.scm:
    599:7  5 (update-cached-checkout _ #:connection-timeout _ # _ # _ …)
In git/remote.scm:
    144:4  4 (_ _ #:reflog-message _ #:fetch-options _)
In ice-9/boot-9.scm:
  1676:22  3 (raise-exception _ #:continuable? _)
In guix/store.scm:
   697:30  2 (_ _)
In ice-9/boot-9.scm:
  1676:22  1 (raise-exception _ #:continuable? _)
In guix/ui.scm:
   890:18  0 (_ _)

guix/ui.scm:890:18: Unrecognized keyword: #:refspecs
```
This PR updates `guile-git`, removes the no longer necessary patches, adds `finalAttrs` and removes `with lib;`.

Tested by `guix pull`ing after overriding `guile-git` with the new version.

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
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [Nixpkgs 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes/rl-2511.section.md) (or backporting [25.05](https://github.com/NixOS/nixpkgs/blob/master/doc/manual/release-notes/rl-2505.section.md) Nixpkgs Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
- [NixOS 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2511.section.md) (or backporting [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) NixOS Release notes)
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other contributing documentation in corresponding paths.

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/424430
base-commit: 056ea1afe3e1713c1bab2e04e2fcd05c78fdcb52
