From: "chenlijun99" <chenlijun99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: llvmPackages.clang unable to find headers of compiler-rt
Date: Fri, 08 Mar 2024 13:50:18 +0000
Message-ID: <294281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294281
X-GitHub-Login: chenlijun99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Given a simple program:
```c
#include <sanitizer/common_interface_defs.h>

int main (int argc, char *argv[]) { return 0; }
```
```sh
$ clang main.c
```
produces
```
main.c:1:10: fatal error: 'sanitizer/common_interface_defs.h' file not found
#include <sanitizer/common_interface_defs.h>
         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
1 error generated.
```
### Expected behavior
The code should also compile with `llvmPackages.clang`, `clang` should be able to find headers of `compiler-rt`.

### Additional context

The same code compiles with `gcc` and `rocmPackages.llvm.clang`. It seems that `rocmPackages` is built very differently compared to `llvmPackages`.

The interested headers are provided by `llvmPackages.compiler-rt.dev`. I tried to look at [nixpkgs/pkgs/development/compilers/llvm/15/compiler-rt](https://github.com/NixOS/nixpkgs/blob/057f9aecfb71c4437d2b27d3323df7f93c010b7e/pkgs/development/compilers/llvm/15/compiler-rt/default.nix), but can't understand how the `dev` output works. I don't see the use of `$dev` at all.

### Notify maintainers

llvmPackages maintainers @dtzWill @Ericson2314 @lovek323 @primeos @RaitoBezarius @rrbutani @sternenseemann
rocmPackages maintainers @acowley @lovesegfault @Madouura @Flakebi

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
$ nix run nixpkgs#nix-info  -- -m 
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.63, NixOS, 24.05 (Uakari), 24.05.20231127.8cfef69`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `not found`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/294281
