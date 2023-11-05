From: "Dich0tomy" <Dich0tomy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: clang-16.0.1 doesn't properly find include paths
Date: Sun, 05 Nov 2023 14:31:33 +0000
Message-ID: <265666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265666
X-GitHub-Login: Dich0tomy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
clang-16.0.1 uses gcc's includes and libstdc++ by default. If we try to link with libc++ it will linker error, because it will still use gcc's includes and the symbols will not match. There's currently no way (that I know of) to make clang use proper includes.

These are the include paths clang finds in a simple environment:
```
#include <...> search starts here:
 /nix/store/l4mfdpx5d4ybn6ki1gjhlcmz6hv5p6kh-compiler-rt-libc-16.0.1-dev/include
 /nix/store/z1n13yl2ww1c6h1z7l9dzrfrqjqm4wm1-libcxx-16.0.1-dev/include
 /nix/store/6bi80vsz2aa0r5j9y16pcz3gkmx80qfj-libcxxabi-16.0.1-dev/include
 /nix/store/dcd1zhv56rk0d2z7akzfjgzr076c4jl9-gcc-12.2.0/include/c++/12.2.0
 /nix/store/dcd1zhv56rk0d2z7akzfjgzr076c4jl9-gcc-12.2.0/include/c++/12.2.0/x86_64-unknown-linux-gnu
 /nix/store/9k6s3zmhj2pvkg8a5s8n7d2sbpffv8hv-clang-wrapper-16.0.1/resource-root/include
 /nix/store/rfw51dqr3qn7b6fjy8hmx6f0x3hfwbx6-glibc-2.37-8-dev/include
```
The `..libcxx-16.0.1-dev/include` path is incorrect, as proper includes are located deeper in `/c++/v1`:
```
$ fd iostream /nix/store/z1n13yl2ww1c6h1z7l9dzrfrqjqm4wm1-libcxx-16.0.1-dev/include
/nix/store/z1n13yl2ww1c6h1z7l9dzrfrqjqm4wm1-libcxx-16.0.1-dev/include/c++/v1/iostream
```
It finds the correct path for gcc (`/c++/12.2.0`) but not for clang.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Write a sample c++ file:
```cpp
#include <iostream>
int main() { std::cout << "a\n"; }
```
2. Use this flake:
```nix
{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/23.05";
    flake-parts.url = "github:hercules-ci/flake-parts";
  };

  outputs = inputs @ {flake-parts, ...}:
    flake-parts.lib.mkFlake {inherit inputs;} {
      systems = ["x86_64-linux"];
      perSystem = {
        config,
        self',
        inputs',
        pkgs,
        system,
        ...
      }: {
        formatter = pkgs.alejandra;

        devShells.default =
          pkgs.mkShell.override {
            stdenv = pkgs.lowPrio pkgs.llvmPackages_16.stdenv;
          } {
            buildInputs = with pkgs; [
              llvmPackages_16.libcxx
              llvmPackages_16.libcxxabi
            ];

            env = {
              FOOBAR = "${pkgs.llvmPackages_16.libcxxClang}";
            };
          };
      };
    };
}
```
`nix develop -c clang++ -stdlib=libc++ file.cpp -v`
3. You will see some verbose output and linker errors at the end.

 Here's my output for reference:
```
tests #trunk ❯ nix develop -c clang++ -stdlib=libc++ whatever.cpp -v
clang version 16.0.1
Target: x86_64-unknown-linux-gnu
Thread model: posix
InstalledDir: /nix/store/hd2nbv87wmcq0l0xcvgm18dhdz0d61dg-clang-16.0.1/bin
Found candidate GCC installation: /nix/store/dcd1zhv56rk0d2z7akzfjgzr076c4jl9-gcc-12.2.0/lib/gcc/x86_64-unknown-linux-gnu/12.2.0
Found candidate GCC installation: /nix/store/dcd1zhv56rk0d2z7akzfjgzr076c4jl9-gcc-12.2.0/lib64/gcc/x86_64-unknown-linux-gnu/12.2.0
Selected GCC installation: /nix/store/dcd1zhv56rk0d2z7akzfjgzr076c4jl9-gcc-12.2.0/lib64/gcc/x86_64-unknown-linux-gnu/12.2.0
Candidate multilib: .;@m64
Selected multilib: .;@m64
 "/nix/store/hd2nbv87wmcq0l0xcvgm18dhdz0d61dg-clang-16.0.1/bin/clang-16" -cc1 -triple x86_64-unknown-linux-gnu -emit-obj -disable-free -clear-ast-before-backend -disable-llvm-verifier -discard-value-names -main-file-name whatever.cpp -mrelocation-model pic -pic-level 2 -fhalf-no-semantic-interposition -mframe-pointer=none -fmath-errno -ffp-contract=on -fno-rounding-math -mconstructor-aliases -funwind-tables=2 -target-cpu x86-64 -tune-cpu generic -mllvm -treat-scalable-fixed-error-as-warning -debugger-tuning=gdb -v -fcoverage-compilation-dir=/mnt/data/sh/tests -nostdsysteminc -resource-dir /nix/store/9k6s3zmhj2pvkg8a5s8n7d2sbpffv8hv-clang-wrapper-16.0.1/resource-root -idirafter /nix/store/rfw51dqr3qn7b6fjy8hmx6f0x3hfwbx6-glibc-2.37-8-dev/include -isystem /nix/store/l4mfdpx5d4ybn6ki1gjhlcmz6hv5p6kh-compiler-rt-libc-16.0.1-dev/include -isystem /nix/store/z1n13yl2ww1c6h1z7l9dzrfrqjqm4wm1-libcxx-16.0.1-dev/include -isystem /nix/store/6bi80vsz2aa0r5j9y16pcz3gkmx80qfj-libcxxabi-16.0.1-dev/include -isystem /nix/store/l4mfdpx5d4ybn6ki1gjhlcmz6hv5p6kh-compiler-rt-libc-16.0.1-dev/include -isystem /nix/store/z1n13yl2ww1c6h1z7l9dzrfrqjqm4wm1-libcxx-16.0.1-dev/include -isystem /nix/store/6bi80vsz2aa0r5j9y16pcz3gkmx80qfj-libcxxabi-16.0.1-dev/include -isystem /nix/store/dcd1zhv56rk0d2z7akzfjgzr076c4jl9-gcc-12.2.0/include/c++/12.2.0 -isystem /nix/store/dcd1zhv56rk0d2z7akzfjgzr076c4jl9-gcc-12.2.0/include/c++/12.2.0/x86_64-unknown-linux-gnu -U _FORTIFY_SOURCE -D _FORTIFY_SOURCE=2 -internal-isystem /nix/store/9k6s3zmhj2pvkg8a5s8n7d2sbpffv8hv-clang-wrapper-16.0.1/resource-root/include -source-date-epoch 315532800 -O2 -Wformat -Wformat-security -Werror=format-security -fdeprecated-macro -fdebug-compilation-dir=/mnt/data/sh/tests -ferror-limit 19 -fwrapv -stack-protector 2 -stack-protector-buffer-size 4 -fgnuc-version=4.2.1 -fcxx-exceptions -fexceptions -fcolor-diagnostics -vectorize-loops -vectorize-slp -faddrsig -D__GCC_HAVE_DWARF2_CFI_ASM=1 -o /tmp/nix-shell.WcEwv4/whatever-a17300.o -x c++ whatever.cpp
clang -cc1 version 16.0.1 based upon LLVM 16.0.1 default target x86_64-unknown-linux-gnu
ignoring duplicate directory "/nix/store/l4mfdpx5d4ybn6ki1gjhlcmz6hv5p6kh-compiler-rt-libc-16.0.1-dev/include"
ignoring duplicate directory "/nix/store/z1n13yl2ww1c6h1z7l9dzrfrqjqm4wm1-libcxx-16.0.1-dev/include"
ignoring duplicate directory "/nix/store/6bi80vsz2aa0r5j9y16pcz3gkmx80qfj-libcxxabi-16.0.1-dev/include"
#include "..." search starts here:
#include <...> search starts here:
 /nix/store/l4mfdpx5d4ybn6ki1gjhlcmz6hv5p6kh-compiler-rt-libc-16.0.1-dev/include
 /nix/store/z1n13yl2ww1c6h1z7l9dzrfrqjqm4wm1-libcxx-16.0.1-dev/include
 /nix/store/6bi80vsz2aa0r5j9y16pcz3gkmx80qfj-libcxxabi-16.0.1-dev/include
 /nix/store/dcd1zhv56rk0d2z7akzfjgzr076c4jl9-gcc-12.2.0/include/c++/12.2.0
 /nix/store/dcd1zhv56rk0d2z7akzfjgzr076c4jl9-gcc-12.2.0/include/c++/12.2.0/x86_64-unknown-linux-gnu
 /nix/store/9k6s3zmhj2pvkg8a5s8n7d2sbpffv8hv-clang-wrapper-16.0.1/resource-root/include
 /nix/store/rfw51dqr3qn7b6fjy8hmx6f0x3hfwbx6-glibc-2.37-8-dev/include
End of search list.
 "/nix/store/9k6s3zmhj2pvkg8a5s8n7d2sbpffv8hv-clang-wrapper-16.0.1/bin/ld" -pie --hash-style=gnu --eh-frame-hdr -m elf_x86_64 -o a.out /nix/store/yaz7pyf0ah88g2v505l38n0f3wg2vzdj-glibc-2.37-8/lib/Scrt1.o /nix/store/yaz7pyf0ah88g2v505l38n0f3wg2vzdj-glibc-2.37-8/lib/crti.o /nix/store/dcd1zhv56rk0d2z7akzfjgzr076c4jl9-gcc-12.2.0/lib/gcc/x86_64-unknown-linux-gnu/12.2.0/crtbeginS.o -L/nix/store/a01vfl384lkmps0fr4hkl1ywyq5ykj15-libcxx-16.0.1/lib -L/nix/store/c3zgr64h1pfjb2i65vb28sxkd1a7w243-libcxxabi-16.0.1/lib -L/nix/store/a01vfl384lkmps0fr4hkl1ywyq5ykj15-libcxx-16.0.1/lib -L/nix/store/c3zgr64h1pfjb2i65vb28sxkd1a7w243-libcxxabi-16.0.1/lib -L/nix/store/yaz7pyf0ah88g2v505l38n0f3wg2vzdj-glibc-2.37-8/lib -L/nix/store/dcd1zhv56rk0d2z7akzfjgzr076c4jl9-gcc-12.2.0/lib/gcc/x86_64-unknown-linux-gnu/12.2.0 -L/nix/store/yazs3bdl481s2kyffgsa825ihy1adn8f-gcc-12.2.0-lib/x86_64-unknown-linux-gnu/lib -L/nix/store/dcd1zhv56rk0d2z7akzfjgzr076c4jl9-gcc-12.2.0//lib -L/nix/store/5gk8zqasr9hdhm9nhl0y7g0g7bf5lvbc-gcc-12.2.0-libgcc/lib -L/nix/store/6jyc26mfzpv3k556mwz7ssj6r77zwz05-clang-16.0.1-lib/lib -L/nix/store/dcd1zhv56rk0d2z7akzfjgzr076c4jl9-gcc-12.2.0/lib64/gcc/x86_64-unknown-linux-gnu/12.2.0 -L/nix/store/dcd1zhv56rk0d2z7akzfjgzr076c4jl9-gcc-12.2.0/lib64/gcc/x86_64-unknown-linux-gnu/12.2.0/../../../../lib64 -dynamic-linker=/nix/store/yaz7pyf0ah88g2v505l38n0f3wg2vzdj-glibc-2.37-8/lib/ld-linux-x86-64.so.2 /tmp/nix-shell.WcEwv4/whatever-a17300.o -rpath /mnt/data/sh/tests/outputs/out/lib64 -rpath /mnt/data/sh/tests/outputs/out/lib -lc++ -lm -lgcc_s -lgcc -lc -lgcc_s -lgcc /nix/store/dcd1zhv56rk0d2z7akzfjgzr076c4jl9-gcc-12.2.0/lib/gcc/x86_64-unknown-linux-gnu/12.2.0/crtendS.o /nix/store/yaz7pyf0ah88g2v505l38n0f3wg2vzdj-glibc-2.37-8/lib/crtn.o
/nix/store/22p5nv7fbxhm06mfkwwnibv1nsz06x4b-binutils-2.40/bin/ld: /tmp/nix-shell.WcEwv4/whatever-a17300.o: in function `main':
whatever.cpp:(.text+0x4): undefined reference to `std::cout'
/nix/store/22p5nv7fbxhm06mfkwwnibv1nsz06x4b-binutils-2.40/bin/ld: whatever.cpp:(.text+0x15): undefined reference to `std::basic_ostream<char, std::char_traits<char> >& std::__ostream_insert<char, std::char_traits<char> >(std::basic_ostream<char, std::char_traits<char> >&, char const*, long)'
/nix/store/22p5nv7fbxhm06mfkwwnibv1nsz06x4b-binutils-2.40/bin/ld: /tmp/nix-shell.WcEwv4/whatever-a17300.o: in function `_GLOBAL__sub_I_whatever.cpp':
whatever.cpp:(.text.startup+0xc): undefined reference to `std::ios_base::Init::Init()'
/nix/store/22p5nv7fbxhm06mfkwwnibv1nsz06x4b-binutils-2.40/bin/ld: whatever.cpp:(.text.startup+0x13): undefined reference to `std::ios_base::Init::~Init()'
clang-16: error: linker command failed with exit code 1 (use -v to see invocation)

```
4. In the verbose output look for the line `#include <...> search starts here:`, under which all the includes will be listed.
5. You can also add the `-E` flag to the command (it will print a lot of output so I suggest using a pager or redirecting to a file). In the generated output at the top you will see the include paths used.

 Here are the few first lines of my output:
```
# 1 "whatever.cpp"
# 1 "<built-in>" 1
# 1 "<built-in>" 3
# 436 "<built-in>" 3
# 1 "<command line>" 1
# 1 "<built-in>" 2
# 1 "whatever.cpp" 2
# 1 "/nix/store/dcd1zhv56rk0d2z7akzfjgzr076c4jl9-gcc-12.2.0/include/c++/12.2.0/iostream" 1 3
# 37 "/nix/store/dcd1zhv56rk0d2z7akzfjgzr076c4jl9-gcc-12.2.0/include/c++/12.2.0/iostream" 3

# 1 "/nix/store/dcd1zhv56rk0d2z7akzfjgzr076c4jl9-gcc-12.2.0/include/c++/12.2.0/x86_64-unknown-linux-gnu/bits/c++config.h" 1 3
# 296 "/nix/store/dcd1zhv56rk0d2z7akzfjgzr076c4jl9-gcc-12.2.0/include/c++/12.2.0/x86_64-unknown-linux-gnu/bits/c++config.h" 3

```
### Expected behavior

It should properly search for `...libcxx-16.0.1-dev/include/c++/v1`

### Notify maintainers

From what I saw all the packages have `lib.maintainers.llvm`, so I'm going to ping these people:
@dtzWill
@ericson2314
@lovek323
@primeos
@raitobezarius
@rrbutani
@sternenseemann

### Metadata
```
tests #trunk ❯ nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.7-xanmod1, NixOS, 23.11 (Tapir), 23.11.20231026.63678e9`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.1`
 - channels(root): `""`
 - channels(b4mbus): `"home-manager-22.11.tar.gz"` # this one is weird because nix-channel --list doesn't print anything
 - nixpkgs: `not found`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/265666
