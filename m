From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_20: 20.1.0-rc3 -> 20.1.1
Date: Wed, 19 Mar 2025 02:57:12 +0000
Message-ID: <387155.c2735197921@nixpkgs.nixlore.dev>
In-Reply-To: <387155@nixpkgs.nixlore.dev>
References: <387155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387155#issuecomment-2735197921
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Error is reproducible on aarch64-linux:
```
mlir> FAILED: tools/mlir-rewrite/CMakeFiles/mlir-rewrite.dir/mlir-rewrite.cpp.o
mlir> /nix/store/8p08lgzbiqvj5fni1d9hxc6ma1z0mh2z-gcc-wrapper-14-20241116/bin/g++ -D__STDC_CONSTANT_MACROS -D__STDC_FORMAT_MACROS -D__STDC_LIMIT_MACROS -I/build/mlir-src-20.1.0/mlir/build/tools/mlir-rewrite -I/build/mlir-src-20.1.0/mlir/tools/mlir-rewrite -I/build/mlir-src-20.1.0/mlir/build/include -I/build/mlir-src-20.1.0/mlir/include -I/build/mlir-src-20.1.0/mlir/tools/mlir-rewrite/../../../clang/include -fPIC -fno-semantic-interposition -fvisibility-inlines-hidden -Werror=date-time -fno-lifetime-dse -Wall -Wextra -Wno-unused-parameter -Wwrite-strings -Wcast-qual -Wno-missing-field-initializers -Wimplicit-fallthrough -Wno-nonnull -Wno-class-memaccess -Wno-redundant-move -Wno-pessimizing-move -Wno-noexcept-type -Wdelete-non-virtual-dtor -Wsuggest-override -Wno-comment -Wno-misleading-indentation -Wctad-maybe-unsupported -fdiagnostics-color -ffunction-sections -fdata-sections -Wundef -O3 -DNDEBUG -std=gnu++17  -fno-exceptions -funwind-tables -fno-exceptions -funwind-tables -MD -MT tools/mlir-rewrite/CMakeFiles/mlir-rewrite.dir/mlir-rewrite.cpp.o -MF tools/mlir-rewrite/CMakeFiles/mlir-rewrite.dir/mlir-rewrite.cpp.o.d -o tools/mlir-rewrite/CMakeFiles/mlir-rewrite.dir/mlir-rewrite.cpp.o -c /build/mlir-src-20.1.0/mlir/tools/mlir-rewrite/mlir-rewrite.cpp
mlir> In file included from /build/mlir-src-20.1.0/mlir/include/mlir/IR/UseDefLists.h:16,
mlir>                  from /build/mlir-src-20.1.0/mlir/include/mlir/IR/Value.h:17,
mlir>                  from /build/mlir-src-20.1.0/mlir/include/mlir/IR/BlockSupport.h:16,
mlir>                  from /build/mlir-src-20.1.0/mlir/include/mlir/IR/OperationSupport.h:18,
mlir>                  from /build/mlir-src-20.1.0/mlir/include/mlir/IR/AsmState.h:18,
mlir>                  from /build/mlir-src-20.1.0/mlir/include/mlir/AsmParser/AsmParser.h:16,
mlir>                  from /build/mlir-src-20.1.0/mlir/tools/mlir-rewrite/mlir-rewrite.cpp:13:
mlir> /build/mlir-src-20.1.0/mlir/include/mlir/IR/Location.h:145:10: fatal error: mlir/IR/BuiltinLocationAttributes.h.inc: No such file or directory
mlir>   145 | #include "mlir/IR/BuiltinLocationAttributes.h.inc"
mlir>       |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
```
