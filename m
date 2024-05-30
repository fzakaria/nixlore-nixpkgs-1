From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] v8: mark vulnerable, move dependents to `nodejs.libv8`
Date: Thu, 30 May 2024 10:03:51 +0000
Message-ID: <315851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315851
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

nixpkgs `v8` package is basically unmaintained (no upgrade in 3 years) and it appears we can move all the dependents to `nodejs.liblv8`.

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
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) (or backporting [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) and [24.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

Result of `nixpkgs-review pr 315851` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  10 packages marked as broken and skipped:

- postgresql12JitPackages.plv8
- postgresql13JitPackages.plv8
- postgresql14JitPackages.plv8
- postgresql15JitPackages.plv8
- postgresql16JitPackages.plv8
- postgresqlJitPackages.plv8
- rubyPackages.libv8
- rubyPackages_3_1.libv8
- rubyPackages_3_2.libv8
- rubyPackages_3_3.libv8

  31 packages built:

- discourse
- discourseAllPlugins
- gitlab
- gitlab-ee
- gollum
- jasp-desktop
- mailcatcher
- postgresql12Packages.plv8
- postgresql13Packages.plv8
- postgresql14Packages.plv8
- postgresqlPackages.plv8 (postgresql15Packages.plv8)
- postgresql16Packages.plv8
- rubyPackages.coffee-script (rubyPackages_3_1.coffee-script)
- rubyPackages.execjs (rubyPackages_3_1.execjs)
- rubyPackages.github-pages (rubyPackages_3_1.github-pages)
- rubyPackages.jekyll-coffeescript (rubyPackages_3_1.jekyll-coffeescript)
- rubyPackages.jekyll-webmention_io (rubyPackages_3_1.jekyll-webmention_io)
- rubyPackages.uglifier (rubyPackages_3_1.uglifier)
- rubyPackages_3_2.coffee-script
- rubyPackages_3_2.execjs
- rubyPackages_3_2.github-pages
- rubyPackages_3_2.jekyll-coffeescript
- rubyPackages_3_2.jekyll-webmention_io
- rubyPackages_3_2.uglifier
- rubyPackages_3_3.coffee-script
- rubyPackages_3_3.execjs
- rubyPackages_3_3.github-pages
- rubyPackages_3_3.jekyll-coffeescript
- rubyPackages_3_3.jekyll-webmention_io
- rubyPackages_3_3.uglifier
- zammad

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/315851
base-commit: d8a5a620da8e1cae5348ede15cd244705e02598c
