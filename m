From: "briancarbone" <briancarbone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `clangd` from `clang-tools` produces different completions for different LLVM package sets
Date: Sat, 03 Aug 2024 05:01:05 +0000
Message-ID: <331923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331923
X-GitHub-Login: briancarbone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Different LLVM package sets produce different completions and code actions in a basic C project with differences identified between 17, 18, and 19. When typing `EXIT_FAILURE`: in version 17, `clangd` will correctly suggest including `<stdlib.h>`; in version 18, `clangd` will incorrectly suggest including `<complex.h>`; in version 19, `clangd` will incorrectly suggest including `<cstdlib>`. This is just one example.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Review then clone the minimal example here: https://github.com/briancarbone/quirky-clangd
2. Run `nix develop .#<version>`, e.g. `nix develop .#18` to enter the shell and generate `compile_commands.json` with `bear`.
3. Observe command completions for various items; compare to other LLVM package sets.

### Expected behavior
Completions for `clangd` should be correct for each version.

### Screenshots
**LLVM Package Set 17** (`nix develop .#17`)
![image](https://github.com/user-attachments/assets/c7706603-3c97-47c0-ad8b-076d9d1f31f5)

**LLVM Package Set 18** (`nix develop .#18`)
![image](https://github.com/user-attachments/assets/c483b8e9-c4e6-42b4-b74f-0e52154906a5)

**LLVM Package Set 19** (`nix develop .#19`)
![image](https://github.com/user-attachments/assets/e5b9ce1f-ebdf-4bf8-9861-b440d6cf2877)

### Additional context
Everything is consistent except for the LLVM package set (and thus `stdenv` and `clang-tools`).

### Notify maintainers
@dtzWill
@ericson2314
@lovek323
@qyliss
@RossComputerGuy
@rrbutani
@sternenseemann

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.12, NixOS, 24.11 (Vicuna), 24.11.20240731.9f918d6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.23.3`
 - channels(root): `""`
 - nixpkgs: `/nix/store/7v6l2v247fmdgfpbs3w91mf6rinai4yk-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/331923
