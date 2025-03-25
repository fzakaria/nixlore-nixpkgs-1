From: "ferrine" <ferrine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.dm-tree: cleanup
Date: Tue, 25 Mar 2025 22:06:16 +0000
Message-ID: <393216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393216
X-GitHub-Login: ferrine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

address PR #384477 and resolves the issue with missing symbol. The essence of the issue was that abseil-cpp library was built with different flags for dm-tree leading to ldd issues only when used with specific libraries linked for the same process (e.g. pyarrow).
```bash
@nixos ➜ nixpkgs git:(dm-tree/fix) 
$ nix-shell -E 'with import <nixpkgs> {}; pkgs.mkShell {buildInputs = [(python3.withPackages (ps: with ps; [pyarrow dm-tree]))];}' --run 'python -c "import pyarrow; import tree; print(True)"
'
Traceback (most recent call last):
  File "<string>", line 1, in <module>
  File "/nix/store/m2flkjzg6a958k7pspyq6rfspn4gsn8d-python3-3.12.9-env/lib/python3.12/site-packages/tree/__init__.py", line 23, in <module>
    from .sequence import _is_attrs
  File "/nix/store/m2flkjzg6a958k7pspyq6rfspn4gsn8d-python3-3.12.9-env/lib/python3.12/site-packages/tree/sequence.py", line 19, in <module>
    from tree import _tree
ImportError: /nix/store/m2flkjzg6a958k7pspyq6rfspn4gsn8d-python3-3.12.9-env/lib/python3.12/site-packages/tree/_tree.cpython-312-x86_64-linux-gnu.so: undefined symbol: _ZNK4absl12lts_20240722
11string_view5rfindEcm
@nixos ➜ nixpkgs git:(dm-tree/fix) 
$ nix-shell -E 'with import ./. {}; pkgs.mkShell {buildInputs = [(python3.withPackages (ps: with ps; [pyarrow dm-tree]))];}' --run 'python -c "import pyarrow; import tree; print(True)"'
this derivation will be built:
  /nix/store/bgbri4frxzkc4v4gmbwhl79bsn77q6pq-python3-3.12.9-env.drv
building '/nix/store/bgbri4frxzkc4v4gmbwhl79bsn77q6pq-python3-3.12.9-env.drv'...
created 248 symlinks in user environment
True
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

Tagging @GaetanLepage for review

---
GitHub: https://github.com/NixOS/nixpkgs/pull/393216
base-commit: f62d6734af4581af614cab0f2aa16bcecfc33c11
