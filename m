From: "xzfc" <xzfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libreoffice-collabora: fix Hydra failure by splitting src derivation
Date: Sat, 27 Jul 2024 21:12:47 +0000
Message-ID: <330510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330510
X-GitHub-Login: xzfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

The [Hydra build of the `libreoffice-collabora`][1] derivation introduced in #329525 fails with the status "Output limit exceeded", particularly at fetchgit of its sources.  Indeed, the full checkout of the git repo along with its submodules takes 4.2 GB which is past the [3.4 GB Hydra's `max_output_size`][2].  Unfortunately, the Collabora branch lacks the tarball releases like the upstream fresh/still variants, so we still have to fetch these submodules.  This PR gives up on the usage of `fetchSubmodules` and instead fetches the submodules using separate `fetchgit` calls.  This makes the structure of the nix expression for the collabora variant closer to the fresh/still variants than the initial version of the collabora variant.

TLDR: replace one huge `fetchgit { fetchSubmodules = true; }` with three smaller `fetchgit` to slip under Hydra limits.

[1]: https://hydra.nixos.org/build/267358376
[2]: https://github.com/NixOS/infra/blob/4b5dd4f974d3f707b64ad60793b8182e645631ed/build/hydra.nix#L51

cc: @7c6f434c

### Checklist

The size of each source and output derivations is less than 3.4 GB.
```console
$ du -sh $(nix-build --no-out-link . -A libreoffice-collabora.src -A libreoffice-collabora.srcs -A libreoffice-collabora)     
1,4G	/nix/store/143dvkjjrq0xl0bl144bzpvjid6c8kxp-core
276M	/nix/store/srg5k7i5qrclih88p5bf26qv9f8i3nrz-help-27f62cd
1,8G	/nix/store/ah72333hkawhmnfwhq1yv3b3nicl0k9j-translations-5fd34a9
1,3G	/nix/store/7vi3x03hbrc967d01yngikw75b5jl85x-libreoffice-24.04.5-4
```
All variants' `.passthru` attributes evaluate without an error. https://github.com/NixOS/nixpkgs/pull/329525#issuecomment-2249505863
```console
$ nix-instantiate --eval --json -E 'with import ./. {}; builtins.stringLength (builtins.toJSON [libreoffice-fresh.unwrapped.passthru libreoffice-still.unwrapped.passthru libreoffice-collabora.passthru])'
32387
```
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
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) (or backporting [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) and [24.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/330510
base-commit: 98ab87a16a0556675609baa698a6beb9ffa1fc2d
