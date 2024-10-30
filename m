From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] qt6.qtModule: support finalAttrs
Date: Wed, 30 Oct 2024 21:29:55 +0000
Message-ID: <352466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352466
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Based on https://www.github.com/NixOS/nixpkgs/pull/331398

Overriding works as it should
```
nix-repl> qt6.qtbase.overrideAttrs (previousAttrs: { nativeBuildInputs = previousAttrs.nativeBuildInputs ++ [ pkgs.hello ]; })
«derivation /nix/store/wyh7snh6nf8mnnp9saffc5sjaqid32wp-qtbase-6.8.0.drv»

nix-repl> p = qt6.qtbase.overrideAttrs (previousAttrs: { nativeBuildInputs = previousAttrs.nativeBuildInputs ++ [ pkgs.hello ]; })

nix-repl> p.nativeBuildInputs
[
  «derivation /nix/store/yp35rww8ybc71bmgdq9b27a7hz2wca99-bison-3.8.2.drv»
  «derivation /nix/store/4rzliqardkl299845js8xwy4p0l4w0bn-flex-2.6.4.drv»
  «derivation /nix/store/rvam632pb8a7j17w3nmai4mg91abzaw1-gperf-3.1.drv»
  «derivation /nix/store/xxm2ks3fdcqfgfiajsldfrz7vz2rjwr4-lndir-1.0.5.drv»
  «derivation /nix/store/dd75caqmnsk3g269hkgsbnbj5gn1xcd3-perl-5.40.0.drv»
  «derivation /nix/store/6kqfi7ndxaiwy25glcc97fkx6dcp2722-pkg-config-wrapper-0.29.2.drv»
  «derivation /nix/store/7b1d2z8lh6a4hjd57j6rjm155djjzddz-which-2.21.drv»
  «derivation /nix/store/s7wkvim8lplr5k4zf0k083ivhwn0im2l-cmake-3.29.6.drv»
  «derivation /nix/store/rbjl8vphyrn9jwaqm7545qwcvwac4jrv-xmlstarlet-1.6.1.drv»
  «derivation /nix/store/9pv5plcg55hln8ihsh4gchhj284sw9q6-ninja-1.12.1.drv»
  «derivation /nix/store/161hd6k485dvr9cx02ccnc1x4n9fzix6-hello-2.12.1.drv»
]

nix-repl> p = qt6.qtbase.overrideAttrs (previousAttrs: { dontWrapQtApps = false; })

nix-repl> p.dontWrapQtApps
false

nix-repl> qt6.qtbase.dontWrapQtApps
true
```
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
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) (or backporting [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) and [24.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/352466
base-commit: 91790fcc6ea7fe1594ae44d7593fccd8ded8e782
