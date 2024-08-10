From: "gen740" <gen740@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Clang Objective-C++ Mode Lacks Standard Library Headers.
Date: Sat, 10 Aug 2024 15:44:38 +0000
Message-ID: <333716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333716
X-GitHub-Login: gen740
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When using `clang` as the Objective-C++ compiler in a Nix shell, the libc++ headers are not included in the include search path.

### Steps To Reproduce
1. Run `nix-shell -p stdenv --run "clang -x objective-c++ -v -E /dev/null"`
```
clang version 16.0.6
Target: arm64-apple-darwin
Thread model: posix
InstalledDir: /nix/store/xdw9w5y9xdjways9xzs7r02zdmky4bim-clang-16.0.6/bin
 (in-process)
 "/nix/store/xdw9w5y9xdjways9xzs7r02zdmky4bim-clang-16.0.6/bin/clang-16" -cc1 -triple arm64-apple-macosx11.0.0 -Wundef-prefix=TARGET_OS_ -Werror=undef-prefix -Wdeprecated-objc-isa-usage -Werror=deprecated-objc-isa-usage -E -disable-free -clear-ast-before-backend -disable-llvm-verifier -discard-value-names -main-file-name null -mrelocation-model pic -pic-level 2 -mframe-pointer=non-leaf -ffp-contract=on -fno-rounding-math -funwind-tables=1 -target-sdk-version=11.0 -fcompatibility-qualified-id-block-type-checking -fvisibility-inlines-hidden-static-local-var -target-cpu apple-m1 -target-feature +v8.5a -target-feature +crc -target-feature +crypto -target-feature +dotprod -target-feature +fp-armv8 -target-feature +fp16fml -target-feature +lse -target-feature +ras -target-feature +rcpc -target-feature +rdm -target-feature +neon -target-feature +zcm -target-feature +zcz -target-feature +fullfp16 -target-feature +sm4 -target-feature +sha3 -target-feature +sha2 -target-feature +aes -target-abi darwinpcs -debugger-tuning=lldb -target-linker-version 951.9 -v -fcoverage-compilation-dir=/Users/gen/home/tmp -nostdsysteminc -resource-dir /nix/store/wsgvg07q93xmaqp6ln58kzr75rg6jm40-clang-wrapper-16.0.6/resource-root -idirafter /nix/store/969fmv0kgwcphwl2bnx0hj85rpb9zwjm-libSystem-11.0.0/include -isysroot /nix/store/dz9y111861ad5b7xnjkfsrl68rim22wj-sdkroot-11.0/MacOSX11.0.sdk -isystem /nix/store/1d19w4dqhfq66h1h4xpzdqs8fgsld61s-libcxx-16.0.6-dev/include -isystem /nix/store/q5slklq70a04q02mx33ch9958xpdcvz3-compiler-rt-libc-16.0.6-dev/include -iframework /nix/store/hfnsr0jxvygasydamz696qdq5xckpsb8-apple-framework-CoreFoundation-11.0.0/Library/Frameworks -isystem /nix/store/1qxv5lvyha8ygdhr5bn0hxmm68bnnp8r-libobjc-11.0.0/include -isystem /nix/store/1d19w4dqhfq66h1h4xpzdqs8fgsld61s-libcxx-16.0.6-dev/include -isystem /nix/store/q5slklq70a04q02mx33ch9958xpdcvz3-compiler-rt-libc-16.0.6-dev/include -iframework /nix/store/hfnsr0jxvygasydamz696qdq5xckpsb8-apple-framework-CoreFoundation-11.0.0/Library/Frameworks -isystem /nix/store/1qxv5lvyha8ygdhr5bn0hxmm68bnnp8r-libobjc-11.0.0/include -U _FORTIFY_SOURCE -U _FORTIFY_SOURCE -D _FORTIFY_SOURCE=2 -internal-isystem /nix/store/wsgvg07q93xmaqp6ln58kzr75rg6jm40-clang-wrapper-16.0.6/resource-root/include -source-date-epoch 315532800 -O2 -Wformat -Wformat-security -Werror=format-security -fdeprecated-macro -fdebug-compilation-dir=/Users/gen/home/tmp -ferror-limit 19 -fzero-call-used-regs=used-gpr -fwrapv -stack-protector 2 -stack-protector-buffer-size 4 -fblocks -fencode-extended-block-signature -fregister-global-dtors-with-atexit -fgnuc-version=4.2.1 -fobjc-runtime=macosx-11.0.0 -fobjc-exceptions -fcxx-exceptions -fexceptions -fmax-type-align=16 -fcolor-diagnostics -vectorize-loops -vectorize-slp -D__GCC_HAVE_DWARF2_CFI_ASM=1 -o - -x objective-c++ /dev/null
clang -cc1 version 16.0.6 based upon LLVM 16.0.6 default target aarch64-apple-darwin23.6.0
ignoring duplicate directory "/nix/store/1d19w4dqhfq66h1h4xpzdqs8fgsld61s-libcxx-16.0.6-dev/include"
ignoring duplicate directory "/nix/store/q5slklq70a04q02mx33ch9958xpdcvz3-compiler-rt-libc-16.0.6-dev/include"
ignoring duplicate directory "/nix/store/1qxv5lvyha8ygdhr5bn0hxmm68bnnp8r-libobjc-11.0.0/include"
ignoring duplicate directory "/nix/store/hfnsr0jxvygasydamz696qdq5xckpsb8-apple-framework-CoreFoundation-11.0.0/Library/Frameworks"
#include "..." search starts here:
#include <...> search starts here:
 /nix/store/1d19w4dqhfq66h1h4xpzdqs8fgsld61s-libcxx-16.0.6-dev/include
 /nix/store/q5slklq70a04q02mx33ch9958xpdcvz3-compiler-rt-libc-16.0.6-dev/include
 /nix/store/1qxv5lvyha8ygdhr5bn0hxmm68bnnp8r-libobjc-11.0.0/include
 /nix/store/hfnsr0jxvygasydamz696qdq5xckpsb8-apple-framework-CoreFoundation-11.0.0/Library/Frameworks (framework directory)
 /nix/store/wsgvg07q93xmaqp6ln58kzr75rg6jm40-clang-wrapper-16.0.6/resource-root/include
 /nix/store/969fmv0kgwcphwl2bnx0hj85rpb9zwjm-libSystem-11.0.0/include
End of search list.
# 1 "/dev/null"
# 1 "<built-in>" 1
# 1 "<built-in>" 3
# 488 "<built-in>" 3
# 1 "<command line>" 1
# 1 "<built-in>" 2
# 1 "/dev/null" 2
```
### Expected behavior
The include search path should include `/nix/store/1d19w4dqhfq66h1h4xpzdqs8fgsld61s-libcxx-16.0.6-dev/include/c++/v1`.

### Additional context
Due to this issue, even simple Objective-C++ code like the following cannot be compiled:
```objective-c++
#include <iostream>

int main(){};
```
### Notify maintainers

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.6.0, macOS 14.6.1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/Users/gen/.nix-defexpr/channels/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/333716
