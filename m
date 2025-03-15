From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/23] emacs: bump elisp pkgs
Date: Sat, 15 Mar 2025 15:01:14 +0000
Message-ID: <390155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390155
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- emacs-overlay commit: 7066864e5344c117e53320bfa798e9131b0eb5db
- [hydra](https://hydra.nix-community.org/eval/329519?filter=x86_64-linux.unstable.packages.)
- new failed toplevel builds:
  - [X] [emacs-cider-decompile-20151122.537](https://hydra.nix-community.org/build/4188683)
  - [X] [emacs-consult-tex-20250306.1724](https://hydra.nix-community.org/build/4160275)
  - [X] [emacs-counsel-codesearch-20180925.803](https://hydra.nix-community.org/build/4121614)
  - [X] [emacs-projectile-codesearch-20180508.1522](https://hydra.nix-community.org/build/4186518)
  - [X] [emacs-brainfuck-mode-20150113.842](https://hydra.nix-community.org/build/4121158)
  - [X] [emacs-clojure-quick-repls-20150814.736](https://hydra.nix-community.org/build/4188690)
  - [X] [emacs-codesearch-20240828.618](https://hydra.nix-community.org/build/4121422)
  - [X] [emacs-consult-gh-with-pr-review-20250309.2223](https://hydra.nix-community.org/build/417710)
  - [X] [emacs-debbugs-0.44](https://hydra.nix-community.org/build/4121766)
  - [X] [emacs-edraw-1.2.0-unstable-2025-02-15](https://hydra.nix-community.org/build/4122119)
  - [X] [emacs-empv-20250225.1652](https://hydra.nix-community.org/build/4123198)
  - [X] [emacs-iregister-20150515.2107](https://hydra.nix-community.org/build/4124597)
  - [X] [emacs-javap-mode-20120223.2208](https://hydra.nix-community.org/build/4124676)
  - [X] [emacs-keystore-mode-20190409.1946](https://hydra.nix-community.org/build/4177463)
  - [X] [emacs-lsp-origami-20230815.704](https://hydra.nix-community.org/build/4186301)
  - [X] [emacs-org-link-beautify-20250313.929](https://hydra.nix-community.org/build/4188827)
  - [X] [emacs-org-timeblock-20241027.805](https://hydra.nix-community.org/build/4135510)
  - [X] [emacs-origami-predef-20200615.1044](https://hydra.nix-community.org/build/4179329)
  - [X] [emacs-rustic-20250310.1415](https://hydra.nix-community.org/build/4179423)
  - [X] [emacs-shampoo-20230522.1722](https://hydra.nix-community.org/build/4136422)
  - [X] [emacs-shell-quasiquote-0.0.20221221.82030](https://hydra.nix-community.org/build/4136437)  [upstream bug](https://debbugs.gnu.org/cgi/bugreport.cgi?bug=77030)
  - [X] [emacs-sx-20240126.2120](https://hydra.nix-community.org/build/4136790)
  - [X] [emacs-workgroups2-20230328.1331](https://hydra.nix-community.org/build/4137393)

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
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [X] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [25.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/390155
base-commit: 25735d0daecd5e84cf6f70f09043b6234686a3a2
