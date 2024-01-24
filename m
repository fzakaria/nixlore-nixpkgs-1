From: "leana8959" <leana8959@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `-iframework` flag added to cross-compiler (gcc)
Date: Wed, 24 Jan 2024 10:38:18 +0000
Message-ID: <283466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283466
X-GitHub-Login: leana8959
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When using `nixpkgs` with the `crossSystem.config = "riscv32-linux-gnu";` option on a `aarch64-darwin` machine, the `iframework` flag is added while the cross-compiler doesn't support it.

My original question on Nix's Discourse is [here](https://discourse.nixos.org/t/risc-v-cross-compilation-on-aarch64-darwin/38721)

### Steps To Reproduce
Steps to reproduce the behavior:
1. Get a shell with this flake:
```nix
{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/release-23.11";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = {
    nixpkgs,
    flake-utils,
    ...
  }:
    flake-utils.lib.eachDefaultSystem (system: let
      pkgs = import nixpkgs {inherit system;};
      riscv64Pkgs =
        (import nixpkgs {
          inherit system;
          crossSystem.config = "riscv32-linux-gnu";
        })
        .buildPackages;
    in {
      devShells.default = pkgs.mkShell {
        buildInputs = with riscv64Pkgs; [
          gcc
        ];
      };
    });
}
```
2. Try compiling something with `gcc`, here was the dummy file I used.
```c
#include <stdio.h>

int i;
int main() {
  printf("hello");
  return 0;
}
```
```console
$ riscv32-linux-gnu-gcc main.c
riscv32-linux-gnu-gcc: error: unrecognized command-line option ‘-iframework’
```
### Expected behavior
`gcc`'s wrapper shouldn't give it the `iframework` flag in this case. The compilation should work.

### Additional context
This section is probably what caused it.
https://github.com/NixOS/nixpkgs/blob/a33e3d607c7eb9a9146a3a356800fd27994a1445/pkgs/build-support/cc-wrapper/setup-hook.sh#L66C1-L78C2
Maybe a better mechanism to also detect whether the target is `*-darwin` would solve this problem ?

### Notify maintainers
@risicle (There's no "maintainer" in the offending shell script, and you're last one in the commit history)

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.2.0, macOS 14.2.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.19.2`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/283466
