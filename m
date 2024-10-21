From: "yuannan" <yuannan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Clang uses old glibs without C++20 module support.
Date: Mon, 21 Oct 2024 22:05:51 +0000
Message-ID: <350358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350358
X-GitHub-Login: yuannan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Clang support for C++20 is a bit shaky due to the wrapper using older gcc and glibc.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install `clang`, (18.1.8 as of writing)
2. Compile a simple program `clang++ -std=c++23 main.cpp`
``` c++
// main.cpp
#include <print>

int main() {
    std::print("hello");
    return 0;
}
```
3. See error as clang is unable to find modules
4. Output with `NIX_DEBUG=1`
```
clang++ /tmp/main.cpp
HARDENING: disabled flags: pacret pie pic stackclashprotection fortify3 shadowstack format zerocallusedregs stackprotector fortify strictoverflow trivialautovarinit
extra flags before to /nix/store/0b2ab873jxnhi68by7dg2hs6f3i5ngx9-clang-18.1.8/bin/clang++:
  -Wl\,-dynamic-linker=/nix/store/sl141d1g77wvhr050ah87lcyz2czdxa3-glibc-2.40-36/lib/ld-linux-x86-64.so.2
  -target
  x86_64-unknown-linux-gnu
original flags to /nix/store/0b2ab873jxnhi68by7dg2hs6f3i5ngx9-clang-18.1.8/bin/clang++:
  /tmp/main.cpp
extra flags after to /nix/store/0b2ab873jxnhi68by7dg2hs6f3i5ngx9-clang-18.1.8/bin/clang++:
  -B/nix/store/sl141d1g77wvhr050ah87lcyz2czdxa3-glibc-2.40-36/lib/
  -idirafter
  /nix/store/n15bxkd7id2gvlwpihm4kp675aqkrwmj-glibc-2.40-36-dev/include
  -B/nix/store/0vsyw5bhwmisszyfd1a0sdnwvnf4qa5a-gcc-13.3.0/lib/gcc/x86_64-unknown-linux-gnu/13.3.0
  --gcc-toolchain=/nix/store/0vsyw5bhwmisszyfd1a0sdnwvnf4qa5a-gcc-13.3.0
  -B/nix/store/ihv16v1bdx0d7xlz8chd2s0d97xx6yix-clang-18.1.8-lib/lib
  -resource-dir=/nix/store/qb1x0mipbcvnkr40xwiwp24gg8lffrc0-clang-wrapper-18.1.8/resource-root
  -B/nix/store/lfabp2rmzyn7ddbhgls0gsjjqckzw3np-binutils-wrapper-2.43.1/bin/
  -isystem
  /nix/store/0vsyw5bhwmisszyfd1a0sdnwvnf4qa5a-gcc-13.3.0/include/c++/13.3.0
  -isystem
  /nix/store/0vsyw5bhwmisszyfd1a0sdnwvnf4qa5a-gcc-13.3.0/include/c++/13.3.0/x86_64-unknown-linux-gnu
  -L/nix/store/sl141d1g77wvhr050ah87lcyz2czdxa3-glibc-2.40-36/lib
  -L/nix/store/0vsyw5bhwmisszyfd1a0sdnwvnf4qa5a-gcc-13.3.0/lib/gcc/x86_64-unknown-linux-gnu/13.3.0
  -L/nix/store/y3kdn61k93rq2jx1lj2x72lnsk0l92qh-gcc-13.3.0-lib/lib
  -L/nix/store/0vsyw5bhwmisszyfd1a0sdnwvnf4qa5a-gcc-13.3.0//lib
  -L/nix/store/lw294qfdnf29lhxqwzy9byrmx975rvn9-gcc-13.3.0-libgcc/lib
  -L/nix/store/ihv16v1bdx0d7xlz8chd2s0d97xx6yix-clang-18.1.8-lib/lib
/tmp/main.cpp:1:10: fatal error: 'print' file not found
    1 | #include <print>
      |          ^~~~~~~
1 error generated.
```
### Expected behavior
A clear and concise description of what you expected to happen.
1. The above program should compile with no problems

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

I've spent some time looking through the source for `cc-wrapper` and I've found a few observations.

1. clang is linking to gcc 13 which doesn't have the modules needed for C++20.
2. I've tried `nix-shell -p llvmPackages.libcxxClang` which and it does have modules for >C++20. However, this brings it's own problems. I believe this is because libcxx doesn't have `features.h` which is normally included by glibc.
```
/nix/store/d0jwbdfynv4d6hn3d43903v82rhinlqk-libcxx-18.1.8-dev/include/c++/v1/__config:517:14: fatal error: 'features.h' file not found
ninja: build stopped: subcommand failed.
```
3. I've tried enabling `libcxx.isLLVM` and with an overlay with no real success.

### Notify maintainers

@dtzWill
@Ericson2314
@lovek323
@alyssais
@RossComputerGuy
@rrbutani
@sternenseemann

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.2-zen1, NixOS, 24.11 (Vicuna), 24.11.20241018.4c2fcb0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.9`
 - channels(root): `""`
 - nixpkgs: `/nix/store/riqkpszjqk02bi1wppfg8ip5xvh102qd-source`

```
I would really appreciate it if someone could help. I've been racking my head against this for the past few days and I need Clang with C++20 support for my work :/

If anyone has gotten it working with a flake or script I'd really appreciate it :)

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/350358
