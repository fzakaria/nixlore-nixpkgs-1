From: "katanallama" <katanallama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] python311Packages.ydata-profiling: init at 4.7.0
Date: Thu, 11 Apr 2024 13:00:43 +0000
Message-ID: <303350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303350
X-GitHub-Login: katanallama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Adds ydata-profiling package and visions package to nixpkgs.

### PhiK
Updated dependencies `scikit-build` to new `scikit-build-core`, added `pathspec` and `pyproject-metadata`.

No longer need to disable the following tests, either removed or now pass
`"test_significance_matrix_hybrid"`
`"test_significance_matrix_mc"`
`"tests/phik_python/integration/"`

### Wordcloud
[Stopword](https://github.com/amueller/word_cloud/blob/main/wordcloud/stopwords) file added, was not previously included causing a build failure.

### ydata-profiling
Also tested with one of their [provided examples](https://github.com/ydataai/ydata-profiling/blob/master/examples/usaairquality/usaairquality.py) that uses both `phik` and `wordcloud` using:
```shell
nix-shell -I nixpkgs=. -p 'with import <nixpkgs> {}; [
  (python3.withPackages (ps: with ps; [ ydata-profiling ]))
]'
```
## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [x] `sandbox = true`
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) (or backporting [23.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md) and [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  12 packages built:

- python311Packages.phik
- python311Packages.phik.dist
- python311Packages.visions
- python311Packages.visions.dist
- python311Packages.wordcloud
- python311Packages.wordcloud.dist
- python311Packages.ydata-profiling
- python311Packages.ydata-profiling.dist
- python312Packages.visions
- python312Packages.visions.dist
- python312Packages.wordcloud
- python312Packages.wordcloud.dist

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/303350
base-commit: d0cbd08daebb6b12bdc20c303542192fd84de140
