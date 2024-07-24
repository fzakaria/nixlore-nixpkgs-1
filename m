From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zed-editor: fix darwin
Date: Wed, 24 Jul 2024 14:28:37 +0000
Message-ID: <329653.c2248146862@nixpkgs.nixlore.dev>
In-Reply-To: <329653@nixpkgs.nixlore.dev>
References: <329653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329653#issuecomment-2248146862
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, a few questions: Is this x86_64-darwin? If so, can you try staging-next? The ld64 update introduces a replacement set of availability headers in the 10.12 SDK that should be more compatible when mixed.

Thank you for the elaborate reply! This is on aarch64-darwin, and already based on staging-next (because the latest Zed version requires rustc 1.79.0, which also still resides in staging-next).

>  Are you able to confirm which clang/Libsystem is being used in the failed invocation (<path to>/clang -v -E -)?

That states clang 16.0.6 with libSystem 11.0.0.
```
clang version 16.0.6
Target: arm64-apple-darwin
Thread model: posix
InstalledDir: /nix/store/xdw9w5y9xdjways9xzs7r02zdmky4bim-clang-16.0.6/bin
 (in-process)
 "/nix/store/xdw9w5y9xdjways9xzs7r02zdmky4bim-clang-16.0.6/bin/clang-16" -cc1 -triple arm64-apple-macosx11.0.0 -Wundef-prefix=TARGET_OS_ -Werror=undef-prefix -Wdeprecated-objc-isa-usage -Werror=deprecated-objc-isa-usage -E -disable-free -clear-ast-before-backend -disable-llvm-verifier -discard-value-names -main-file-name - -mrelocation-model pic -pic-level 2 -mframe-pointer=non-leaf -ffp-contract=on -fno-rounding-math -funwind-tables=1 -fcompatibility-qualified-id-block-type-checking -fvisibility-inlines-hidden-static-local-var -target-cpu apple-m1 -target-feature +v8.5a -target-feature +crc -target-feature +crypto -target-feature +dotprod -target-feature +fp-armv8 -target-feature +fp16fml -target-feature +lse -target-feature +ras -target-feature +rcpc -target-feature +rdm -target-feature +neon -target-feature +zcm -target-feature +zcz -target-feature +fullfp16 -target-feature +sm4 -target-feature +sha3 -target-feature +sha2 -target-feature +aes -target-abi darwinpcs -debugger-tuning=lldb -target-linker-version 951.9 -v -fcoverage-compilation-dir=/Users/niklaskorz/dev/nix/nixpkgs -nostdsysteminc -resource-dir /nix/store/wsgvg07q93xmaqp6ln58kzr75rg6jm40-clang-wrapper-16.0.6/resource-root -idirafter /nix/store/969fmv0kgwcphwl2bnx0hj85rpb9zwjm-libSystem-11.0.0/include -internal-isystem /nix/store/wsgvg07q93xmaqp6ln58kzr75rg6jm40-clang-wrapper-16.0.6/resource-root/include -fdebug-compilation-dir=/Users/niklaskorz/dev/nix/nixpkgs -ferror-limit 19 -stack-protector 1 -fblocks -fencode-extended-block-signature -fregister-global-dtors-with-atexit -fgnuc-version=4.2.1 -fmax-type-align=16 -fcolor-diagnostics -D__GCC_HAVE_DWARF2_CFI_ASM=1 -o - -x c -
clang -cc1 version 16.0.6 based upon LLVM 16.0.6 default target aarch64-apple-darwin23.5.0
#include "..." search starts here:
#include <...> search starts here:
 /nix/store/wsgvg07q93xmaqp6ln58kzr75rg6jm40-clang-wrapper-16.0.6/resource-root/include
 /nix/store/969fmv0kgwcphwl2bnx0hj85rpb9zwjm-libSystem-11.0.0/include
```
