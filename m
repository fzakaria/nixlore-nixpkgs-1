From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dynarmic: init at 6.7.0-unstable-2025-03-16; azahar: use system dynarmic, fix darwin build
Date: Fri, 18 Jul 2025 22:21:36 +0000
Message-ID: <422983.c3090913086@nixpkgs.nixlore.dev>
In-Reply-To: <422983@nixpkgs.nixlore.dev>
References: <422983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422983#issuecomment-3090913086
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

on aarch64-darwin:

```
dynarmic-aarch64-darwin> build flags: -j2
dynarmic-aarch64-darwin> [1/212] Building C object src/dynarmic/CMakeFiles/dynarmic.dir/backend/exception_handler_macos_mig.c.o
dynarmic-aarch64-darwin> FAILED: src/dynarmic/CMakeFiles/dynarmic.dir/backend/exception_handler_macos_mig.c.o
dynarmic-aarch64-darwin> /nix/store/cdjiamwcmyzbd48jz4nqdmxfpinp9d6w-clang-wrapper-19.1.7/bin/clang -DDYNARMIC_ENABLE_CPU_FEATURE_DETECTION=1 -DFMT_SHARED -DFMT_USE_USER_DEFINED_LITERALS=1 -Ddynarmic_EXPORTS -I/tmp/nix-build-dynarmic-6.7.0-unstable-2025-03-16.drv-0/source/src/dynarmic/.. -O3 -DNDEBUG -isysroot /nix/store/03yi1jcbkpb693las8rkq4wmakg5m8yx-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk -fPIC -Wall -Wextra -Wcast-qual -pedantic -Wno-missing-braces -pedantic-errors -Werror -fbracket-depth=1024 -MD -MT src/dynarmic/CMakeFiles/dynarmic.dir/backend/exception_handler_macos_mig.c.o -MF src/dynarmic/CMakeFiles/dynarmic.dir/backend/exception_handler_macos_mig.c.o.d -o src/dynarmic/CMakeFiles/dynarmic.dir/backend/exception_handler_macos_mig.c.o -c /tmp/nix-build-dynarmic-6.7.0-unstable-2025-03-16.drv-0/source/src/dynarmic/backend/exception_handler_macos_mig.c
dynarmic-aarch64-darwin> /tmp/nix-build-dynarmic-6.7.0-unstable-2025-03-16.drv-0/source/src/dynarmic/backend/exception_handler_macos_mig.c:11:14: fatal error: 'dynarmic/backend/arm64/mig/mach_exc_server.c' file not found
dynarmic-aarch64-darwin>    11 | #    include "dynarmic/backend/arm64/mig/mach_exc_server.c"
dynarmic-aarch64-darwin>       |              ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
dynarmic-aarch64-darwin> 1 error generated.
dynarmic-aarch64-darwin> [2/212] Building CXX object src/dynarmic/CMakeFiles/dynarmic.dir/cmake_pch.hxx.pch
dynarmic-aarch64-darwin> ninja: build stopped: subcommand failed.
```
