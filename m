From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] electrum: add patch for aiorpcx 0.24 compatibility
Date: Sun, 09 Feb 2025 19:44:14 +0000
Message-ID: <380708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380708
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`electrum` build [broke](https://hydra.nixos.org/build/287723280) due to the `aiorpcx` update in https://github.com/NixOS/nixpkgs/commit/4bbf5300d44ee9420a59650ba668f70e3f101bde via https://github.com/NixOS/nixpkgs/pull/375144 .

Upstream already has [a patch](https://github.com/spesmilo/electrum/commit/171aa5ee5ad4e25b9da10f757d9d398e905b4945), however, it&#39;s not so easy to apply:

*   the patch patches the file `/run_electrum` in the source repo
*   in the source repo, there is a symlink `/electrum/electrum` pointing to `../run_electrum`, i.e., to the file that is patched
*   in the source distribution tarball used by nixpkgs, `/electrum/electrum` is a simple copy of `/run_electrum` (probably the result of whatever process generates the tarball)
*   the file `/electrum/electrum` is used as executable in the package output
*   besides, the patch also attempts to patch the file `requirements.txt`, but fails with conflicts

Hence, although the patch will likely fix the next electrum release, just applying it to our source does not fix the issue.  To work around that, this pull request ~~also adds a copy command to the `postFixup` section to copy the patched `/run_electrum` over the unpatched `/electrum/electrum`.  This is also explained in a comment near the `fetchpatch` line, so whoever removes the patch when it is no longer needed is also reminded of removing the copy command below.~~ applies the changes from the patch file "by hand", with `substituteInPlace`.  Additionally, it converts existing `substituteInPlace` invocations to `--replace-fail` and drop two unneeded replacements (see the commits for details).

Note: https://github.com/NixOS/nixpkgs/pull/309576 also adds a (also temporary) patch for `aiorpcx` compatibility and experienced the same problem described above, ~~and employed the same solution~~.

Notifying maintainers: @joachifm @np @prusnak @chewblacka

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
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [25.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

More: Tested few `electrum` functionality

- [x] `electrum` starts
- [x] `electrum` lists known transaction
- [x] `electrum` lists known addresses
- [x] "Electrum" shows up in the Xfce start menu, which starts `electrum` as expected

`nixpkgs-review` tries to rebuild 2820 packages and was therefore skipped.

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/380708
base-commit: fd2451f9a5f957b9dfc1c110d7054f7086511698
