From: "stuebinm" <stuebinm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] treewide: remove lib.mdDoc
Date: Sat, 13 Apr 2024 13:45:33 +0000
Message-ID: <303841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303841
X-GitHub-Login: stuebinm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Motivation

`lib.mdDoc` has been a no-op (i.e., been defined as `mdDoc = id`) since [the completion of the docs migration and the removal of Docbook](https://github.com/NixOS/nixpkgs/pull/237557) about ten months ago. Nevertheless, it is still used in many, many places, and it seems unrealistic to remove it from each module one-by-one ([tracking issue on this](https://github.com/NixOS/nixpkgs/issues/300735)).

## Description of changes

This removes all uses of `lib.mdDoc` anywhere in nixpkgs. As was discussed in the docs matrix channel, it also replaces `mdDoc`'s definition with a call to `lib.warn` giving a hint to downstream module authors that they should likewise remove its use.

The string `mdDoc` remains in nixpkgs in only four cases: its own definition, once as a literal string in the [nixos-render-docs python script](https://github.com/stuebinm/nixpkgs/blob/fda2bf247bb4585d5b82b5d22ec8312d17160de2/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/options.py#L110) (where it can probably be removed as well, but I'm not familiar enough with it to make changes there), and twice in commented-out nix code.

The manuals built before and after this change are identical (according to `diffoscope` the only change is a store path referencing the module directory, where change is unavoidable if we change the nix source files).

## Implementation details

As with https://github.com/NixOS/nixpkgs/pull/297084 I generated these changes via my own [`rnix`-based rust utility](https://stuebinm.eu/git/nixq/tree/?id=a0459645638fe1397aa4f5e01a8f9093911ccf6c), which is syntax-aware enough to both find actual use-sites & hopefully smart enough to remove then-redundant parens and whitespace, leaving the actual nix code in (i think) a reasonably clean-looking state.

I've also split this up into several commits (one each for changing `nixos`, `lib`, and `pkgs/top-level/config.nix`, and a final one for changing `mdDoc`'s definition) in hopes of making it at least slightly less unwieldy to review.

(note for reviewers: re-generating these changes takes only a few seconds, so please don't worry about this branch going out-of-sync with `master` quickly; if need be, I can regenerate the same changes on a more current `master` before merging)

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
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) (or backporting [23.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md) and [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/303841
base-commit: 59e8caa7279e2be72429049f416a337453fc0f69
