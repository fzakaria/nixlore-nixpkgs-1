From: "nuwawa" <nuwawa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `stdenvAdapters.useMoldLinker` and `mold` is not working on Darwin
Date: Mon, 02 Sep 2024 09:25:53 +0000
Message-ID: <338970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338970
X-GitHub-Login: nuwawa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`stdenvAdapters.useMoldLinker` is broken on macOS.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enter shell with `mold` as linker (`ld`) in `stdenv` in macOS.

`shell.nix`:
```nix
{
  pkgs ? import <nixpkgs> { },
}:
pkgs.mkShell.override { stdenv = pkgs.stdenvAdapters.useMoldLinker pkgs.stdenv; } { } # default stdenv in darwin is clangStdenv
```
2. Try to compile any program (e.g. `int main() {}`):
```console
$ echo "int main() { return 0; }" > main.c
$ cc main.c
clang-16: error: invalid linker name in argument '-fuse-ld=mold'
```
In one line:
```
nix-shell -E '{ pkgs ? import <nixpkgs> {} }: pkgs.mkShell.override { stdenv = pkgs.stdenvAdapters.useMoldLinker pkgs.stdenv; } {}' --run 'echo "int main() {}" | c++ -x c++ -'
```
### Expected behavior
Program links and compiles.

### Additional context

There are multiple issues:
1. `clang` on Darwin requires absolute path for linker, while `stdenvAdapters.useMoldLinker` doesn't add path. This is not the issue on Linux, for some reason.
https://github.com/NixOS/nixpkgs/blob/3ced993e74e20617ca6a489a10bd60aebde7714b/pkgs/stdenv/adapters.nix#L279

2. Even with absolute path, it doesn't work when targeting Darwin, since `mold` macOS support is somewhat incomplete.
```
[nix-shell:~]$ clang -fuse-ld=/nix/store/syjvjxak1dyxh5ih5b3h0zmdy22c72vj-mold-2.33.0/bin/mold main.c  -v
clang version 16.0.6
Target: x86_64-apple-darwin
Thread model: posix
InstalledDir: /nix/store/4lfrpghx5qbx7ym8lv0w9rnzxxaihpzb-clang-16.0.6/bin
 "/nix/store/4lfrpghx5qbx7ym8lv0w9rnzxxaihpzb-clang-16.0.6/bin/clang-16" -cc1 -triple x86_64-apple-macosx10.12.0 -Wundef-prefix=TARGET_OS_ -Werror=undef-prefix -Wdeprecated-objc-isa-usage -Werror=deprecated-objc-isa-usage -emit-obj -disable-free -clear-ast-before-backend -disable-llvm-verifier -discard-value-names -main-file-name main.c -mrelocation-model pic -pic-level 2 -mframe-pointer=all -ffp-contract=on -fno-rounding-math -funwind-tables=2 -faligned-alloc-unavailable -target-sdk-version=10.12.4 -fcompatibility-qualified-id-block-type-checking -fvisibility-inlines-hidden-static-local-var -target-cpu penryn -tune-cpu generic -mllvm -treat-scalable-fixed-error-as-warning -debugger-tuning=lldb -target-linker-version 951.9 -v -fcoverage-compilation-dir=/Users/runner/work/actions-playground/actions-playground -nostdsysteminc -resource-dir /nix/store/h7qvxg74vb13lfx5dh0r29ys30b4n26m-clang-wrapper-16.0.6/resource-root -idirafter /nix/store/9av79iiy4ianwnklxx0hl4q55ak9n6ws-Libsystem-1238.60.2/include -isysroot /nix/store/0jhdm020qyllac6m2wqmifr0fsimj6m8-sdkroot-10.12.4/MacOSX10.12.4.sdk -isystem /nix/store/6i4wvp977zca0a4avnlw75hq7hagwryv-libcxx-16.0.6-dev/include -isystem /nix/store/lckhx6fmrjq23y9vbs95nv6qawyi7sxm-compiler-rt-libc-16.0.6-dev/include -iframework /nix/store/1f0ddk96vg892cwd3ncfncqg5lmqn8l4-apple-framework-CoreFoundation/Library/Frameworks -isystem /nix/store/6i4wvp977zca0a4avnlw75hq7hagwryv-libcxx-16.0.6-dev/include -isystem /nix/store/lckhx6fmrjq23y9vbs95nv6qawyi7sxm-compiler-rt-libc-16.0.6-dev/include -iframework /nix/store/1f0ddk96vg892cwd3ncfncqg5lmqn8l4-apple-framework-CoreFoundation/Library/Frameworks -U _FORTIFY_SOURCE -U _FORTIFY_SOURCE -D _FORTIFY_SOURCE=2 -internal-isystem /nix/store/h7qvxg74vb13lfx5dh0r29ys30b4n26m-clang-wrapper-16.0.6/resource-root/include -source-date-epoch 315532800 -O2 -Wformat -Wformat-security -Werror=format-security -fdebug-compilation-dir=/Users/runner/work/actions-playground/actions-playground -ferror-limit 19 -fzero-call-used-regs=used-gpr -fwrapv -stack-protector 2 -stack-protector-buffer-size 4 -fblocks -fencode-extended-block-signature -fregister-global-dtors-with-atexit -fgnuc-version=4.2.1 -fmax-type-align=16 -fcolor-diagnostics -vectorize-loops -vectorize-slp -D__GCC_HAVE_DWARF2_CFI_ASM=1 -o /tmp/main-b24d98.o -x c main.c
clang -cc1 version 16.0.6 based upon LLVM 16.0.6 default target x86_64-apple-darwin22.6.0
ignoring duplicate directory "/nix/store/6i4wvp977zca0a4avnlw75hq7hagwryv-libcxx-16.0.6-dev/include"
ignoring duplicate directory "/nix/store/lckhx6fmrjq23y9vbs95nv6qawyi7sxm-compiler-rt-libc-16.0.6-dev/include"
ignoring duplicate directory "/nix/store/1f0ddk96vg892cwd3ncfncqg5lmqn8l4-apple-framework-CoreFoundation/Library/Frameworks"
#include "..." search starts here:
#include <...> search starts here:
 /nix/store/6i4wvp977zca0a4avnlw75hq7hagwryv-libcxx-16.0.6-dev/include
 /nix/store/lckhx6fmrjq23y9vbs95nv6qawyi7sxm-compiler-rt-libc-16.0.6-dev/include
 /nix/store/1f0ddk96vg892cwd3ncfncqg5lmqn8l4-apple-framework-CoreFoundation/Library/Frameworks (framework directory)
 /nix/store/h7qvxg74vb13lfx5dh0r29ys30b4n26m-clang-wrapper-16.0.6/resource-root/include
 /nix/store/9av79iiy4ianwnklxx0hl4q55ak9n6ws-Libsystem-1238.60.2/include
End of search list.

"/nix/store/syjvjxak1dyxh5ih5b3h0zmdy22c72vj-mold-2.33.0/bin/mold" -demangle -lto_library /nix/store/2jgbmi7589wfwv13qk580r1swhx180f6-llvm-16.0.6-lib/lib/libLTO.dylib -dynamic -arch x86_64 -platform_version macos 10.12.0 10.12.4 -syslibroot /nix/store/0jhdm020qyllac6m2wqmifr0fsimj6m8-sdkroot-10.12.4/MacOSX10.12.4.sdk -o a.out -L/nix/store/zmaqw40hgcvg56nfm7nqwf69jd0h6nn5-libcxx-16.0.6/lib -L/nix/store/y7crbkd8jya3k2jgrdf8q92y639c0ihr-compiler-rt-libc-16.0.6/lib -L/nix/store/zmaqw40hgcvg56nfm7nqwf69jd0h6nn5-libcxx-16.0.6/lib -L/nix/store/y7crbkd8jya3k2jgrdf8q92y639c0ihr-compiler-rt-libc-16.0.6/lib -L/nix/store/9av79iiy4ianwnklxx0hl4q55ak9n6ws-Libsystem-1238.60.2/lib -L/nix/store/jfp96rlamjqixn7gd0n1kf3fk1blx39r-clang-16.0.6-lib/lib -L/nix/store/zmaqw40hgcvg56nfm7nqwf69jd0h6nn5-libcxx-16.0.6/lib /tmp/main-b24d98.o -arch x86_64 -lSystem /nix/store/h7qvxg74vb13lfx5dh0r29ys30b4n26m-clang-wrapper-16.0.6/resource-root/lib/darwin/libclang_rt.osx.a -F/nix/store/1f0ddk96vg892cwd3ncfncqg5lmqn8l4-apple-framework-CoreFoundation/Library/Frameworks -F/nix/store/1f0ddk96vg892cwd3ncfncqg5lmqn8l4-apple-framework-CoreFoundation/Library/Frameworks


mold: fatal: unknown command line option: -dynamic; -dynamic is a macOS linker's option. mold does not support macOS.
clang-16: error: linker command failed with exit code 1 (use -v to see invocation)
```There is an abandoned ex-commercial fork of `mold` that supports macOS: [`sold`](https://github.com/bluewhalesystems/sold).

### Notify maintainers

@Artturin [author of `stdenvAdapters.useMoldLinker`]

[maintainers of `mold`]
@azahi
@paveloom

### Metadata
```console
bash-3.2$  nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 22.6.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.24.4`
 - nixpkgs: `/nix/store/9qq0zf30wi74pz66rr05zmxq0nv17q1p-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/338970
