From: "Rucadi" <Rucadi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] raylib: 5.0 -> 5.5
Date: Mon, 02 Dec 2024 11:42:12 +0000
Message-ID: <361060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361060
X-GitHub-Login: Rucadi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Raylib is an orphaned module, it has not been updated from nixpkgs although it has been receiving some interesting updates.

I don't want to become the raylib package maintainer, but I would want to update this.

at the same time, raylib-python-cffi also needs to be updated to the latest version.

While the patch for raylib is no longer needed, I don't know if the ffi still requires them, I would like if you @sigmanificient check this PR since you are the maintainer of cffi, and update it if necessary :)
```
$ git worktree add /home/rucadi/.cache/nixpkgs-review/rev-57fa2a6f9f53c0e45b20ab39afe2b7a1566fa64e/nixpkgs f5e0837efc3685fd9c9b7f340da170314793ab12
Preparing worktree (detached HEAD f5e0837efc36)
Updating files: 100% (44613/44613), done.
HEAD is now at f5e0837efc36 proton-ge-bin: Automate switching to new GE-Proton version after update (#355066)
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f <nixpkgs> --nix-path nixpkgs=/home/rucadi/.cache/nixpkgs-review/rev-57fa2a6f9f53c0e45b20ab39afe2b7a1566fa64e/nixpkgs nixpkgs-overlays=/run/user/1000/tmp3z422dsv -qaP --xml --out-path --show-trace --no-allow-import-from-derivation

$ git merge --no-commit --no-ff 57fa2a6f9f53c0e45b20ab39afe2b7a1566fa64e
Automatic merge went well; stopped before committing as requested
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f <nixpkgs> --nix-path nixpkgs=/home/rucadi/.cache/nixpkgs-review/rev-57fa2a6f9f53c0e45b20ab39afe2b7a1566fa64e/nixpkgs nixpkgs-overlays=/run/user/1000/tmp3z422dsv -qaP --xml --out-path --show-trace --no-allow-import-from-derivation --meta
6 packages updated:
eepers python311Packages.raylib-python-cffi (5.0.0.3 → 5.5.0.2) python312Packages.raylib-python-cffi (5.0.0.3 → 5.5.0.2) raylib (5.0 → 5.5) raylib-games snekim

$ nix build --file /nix/store/89ax6r73alrwx78yhlbnff1sdmqq886r-nixpkgs-review-2.10.4/lib/python3.11/site-packages/nixpkgs_review/nix/review-shell.nix --nix-path nixpkgs=/home/rucadi/.cache/nixpkgs-review/rev-57fa2a6f9f53c0e45b20ab39afe2b7a1566fa64e/nixpkgs nixpkgs-overlays=/run/user/1000/tmp3z422dsv --extra-experimental-features nix-command no-url-literals --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed --argstr system x86_64-linux --argstr nixpkgs-path /home/rucadi/.cache/nixpkgs-review/rev-57fa2a6f9f53c0e45b20ab39afe2b7a1566fa64e/nixpkgs --argstr nixpkgs-config-path /run/user/1000/tmpwxc2n5su.nix --argstr attrs-path /home/rucadi/.cache/nixpkgs-review/rev-57fa2a6f9f53c0e45b20ab39afe2b7a1566fa64e/attrs.nix
8 packages built:
eepers python311Packages.raylib-python-cffi python311Packages.raylib-python-cffi.dist python312Packages.raylib-python-cffi python312Packages.raylib-python-cffi.dist raylib raylib-games snekim

$ /nix/store/fwrdsdlpqfhm6p4z9dk19vniw14mmq3s-nix-2.18.2/bin/nix-shell --argstr system x86_64-linux --argstr nixpkgs-path /home/rucadi/.cache/nixpkgs-review/rev-57fa2a6f9f53c0e45b20ab39afe2b7a1566fa64e/nixpkgs --argstr nixpkgs-config-path /run/user/1000/tmpwxc2n5su.nix --argstr attrs-path /home/rucadi/.cache/nixpkgs-review/rev-57fa2a6f9f53c0e45b20ab39afe2b7a1566fa64e/attrs.nix --nix-path nixpkgs=/home/rucadi/.cache/nixpkgs-review/rev-57fa2a6f9f53c0e45b20ab39afe2b7a1566fa64e/nixpkgs nixpkgs-overlays=/run/user/1000/tmp3z422dsv /nix/store/89ax6r73alrwx78yhlbnff1sdmqq886r-nixpkgs-review-2.10.4/lib/python3.11/site-packages/nixpkgs_review/nix/review-shell.nix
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
- [X] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/361060
base-commit: 8c819ae53d1f72dcc74387e6f7d4c6d5bc439e8a
