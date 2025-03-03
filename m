From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] pytestCheckHook: support inclusion and exclusion of path globs, test items, keywords, and markers
Date: Mon, 03 Mar 2025 00:09:48 +0000
Message-ID: <386513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386513
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If applied, pytestCheckHook will accept
- `enabledTestPaths` and `disabledTestPaths` to include/exclude either path globs or test items (`<file path>::<specifier>`)
- `enabledTests` and `disabledTests` to include/exclude keywords
- `enabledTestMarks` and `disabledTestMarks` to include/exclude markers

The inclusion corresponds to the positional arguments of `pytest`, as described by [the PyTest documentation](https://docs.pytest.org/en/stable/how-to/usage.html).

The path globs inside `enabledTestPaths` is expanded using an in-line Python script powered by the `glob` module from the Python Standard Library. `enabledTestPaths` is crucial for deprecating `pytestFlagsArray`, or we'll have to specify globbed paths inside `preCheck`. Other attributes also enhance the structural selection of the test cases.

This enhancement is essential to the tree-wide transition to deprecate the non `__structuredAttrs`-compatible `pytestFlagsArray` flags. See the previous discussion: https://github.com/NixOS/nixpkgs/pull/347194#issuecomment-2583298737

The keyword and markers expressions shares the same form `((inc1) or (inc2)) and not (exc1) and not (exc2)`, and are passed to `-k` and `-m` respectively.

I have considered renaming them to `includeTests` and `excludeTests`, but I'm unsure if tree-wide renaming from `disabledTests` to `excludeTests` would be worthwhile.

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
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/386513
base-commit: ce179bc5240c45edf67da239268359acbb5aa8b9
