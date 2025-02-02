From: "deng232" <deng232@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: clangd in clangStdenv unable to find standard library. [pp_file_not_found] Line 1: 'iostream' file not found
Date: Sun, 02 Feb 2025 20:19:10 +0000
Message-ID: <378923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/378923
X-GitHub-Login: deng232
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

clangd in clangStdenv unable to find standard library header

### Steps to reproduce

shell:
```
#doesn't matter weather is clangStdenv or  libcxxstdenv
{ pkgs ? import <nixpkgs> {} }: pkgs.mkShell.override { stdenv = pkgs.llvmPackages.stdenv; } {
  packages = with pkgs; [bear meson ninja pkg-config gcc];
  name = "cpp";
}
```
main.cpp:
```
#include <iostream>

int main() { std::cout << "Hello World!\n"; }

```
by exec ```bear -- clang++ main.cpp```.  compile_commands.json generated, compile without issue

exec ```clangd --check main.cpp```
outputs:
```
 clangd --check=main.cpp
I[15:11:33.311] clangd version 19.1.6
I[15:11:33.311] Features: linux
I[15:11:33.311] PID: 194044
I[15:11:33.311] Working directory: /home/deng/test
I[15:11:33.311] argv[0]: clangd
I[15:11:33.311] argv[1]: --check=main.cpp
I[15:11:33.311] Entering check mode (no LSP server)
I[15:11:33.311] Testing on source file /home/deng/test/main.cpp
I[15:11:33.311] Loading compilation database...
I[15:11:33.313] Loaded compilation database from /home/deng/test/compile_commands.json
I[15:11:33.313] Compile command from CDB is: [/home/deng/test] /nix/store/591apldfgm1gr238rbfc8ib0y1z8ng2y-gcc-wrapper-14-20241116/bin/c++ --driver-mode=g++ -c -resource-dir=/nix/store/2d1r5kvz7plg24bwb316972knqmiyf2p-clang-19.1.6/lib/clang/19 -- /home/deng/test/main.cpp
I[15:11:33.313] Parsing command...
I[15:11:33.315] internal (cc1) args are: -cc1 -triple x86_64-unknown-linux-gnu -fsyntax-only -disable-free -clear-ast-before-backend -disable-llvm-verifier -discard-value-names -main-file-name main.cpp -mrelocation-model pic -pic-level 2 -pic-is-pie -mframe-pointer=all -fmath-errno -ffp-contract=on -fno-rounding-math -mconstructor-aliases -funwind-tables=2 -target-cpu x86-64 -tune-cpu generic -debugger-tuning=gdb -fdebug-compilation-dir=/home/deng/test -fcoverage-compilation-dir=/home/deng/test -resource-dir /nix/store/2d1r5kvz7plg24bwb316972knqmiyf2p-clang-19.1.6/lib/clang/19 -internal-isystem /nix/store/2d1r5kvz7plg24bwb316972knqmiyf2p-clang-19.1.6/lib/clang/19/include -internal-isystem /usr/local/include -internal-externc-isystem /include -internal-externc-isystem /usr/include -source-date-epoch 315532800 -fdeprecated-macro -ferror-limit 19 -fgnuc-version=4.2.1 -fskip-odr-check-in-gmf -fcxx-exceptions -fexceptions -no-round-trip-args -faddrsig -D__GCC_HAVE_DWARF2_CFI_ASM=1 -x c++ /home/deng/test/main.cpp
I[15:11:33.315] Building preamble...
I[15:11:33.320] Built preamble of size 238260 for file /home/deng/test/main.cpp version null in 0.01 seconds
I[15:11:33.320] Indexing headers...
E[15:11:33.320] [pp_file_not_found] Line 1: 'iostream' file not found
I[15:11:33.320] Building AST...
E[15:11:33.323] IncludeCleaner: Failed to get an entry for resolved path : No such file or directory
E[15:11:33.323] [undeclared_var_use] Line 3: use of undeclared identifier 'std'
I[15:11:33.323] Indexing AST...
I[15:11:33.323] Building inlay hints
I[15:11:33.323] Building semantic highlighting
I[15:11:33.323] Testing features at each token (may be slow in large files)
E[15:11:33.324] IncludeCleaner: Failed to get an entry for resolved path : No such file or directory
I[15:11:33.325] All checks completed, 2 errors
```
### Expected behaviour

indexing headers without issue.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context
```whereis clangd``` showing only one clangd, but ```whereis clang``` shows two clang, a wrapped and no wrapped.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.11, NixOS, 25.05 (Warbler), 25.05.20250126.852ff1d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/nix/store/wshnc0kqk1qz7iffb1yqri8a5cy6v7w5-source`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/378923
