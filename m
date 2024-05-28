From: "Nanotwerp" <Nanotwerp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_git: update to 19.0.0-unstable-2024-06-12
Date: Tue, 28 May 2024 05:55:13 +0000
Message-ID: <304141.c2134399319@nixpkgs.nixlore.dev>
In-Reply-To: <304141@nixpkgs.nixlore.dev>
References: <304141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304141#issuecomment-2134399319
X-GitHub-Login: Nanotwerp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, maybe I didn't successfully override `libunwind` after all. After testing with `nix repl`, I found out that adding `pkgs.llvmPackages_git.clangUseLLVM` (meaning version `19.0.0-unstable-2024-04-07`) to its `nativeBuildInputs` allows to `libunwind` to successfully compile. Note that it also fails to compile with the same error if I instead add the `clangUseLLVM` of `19.0.0-unstable-2024-05-26` to `nativeBuildInputs`. This leads me to think the updated `clang` is the actual issue.

`nix-repl> :b inputs.llvmPackages_git.outputs.legacyPackages.x86_64-linux.llvmPackages_git.libunwind`:
```
error: builder for '/nix/store/fzs4mna736pixfk7vm9pb6npfz4bq7j3-libunwind-19.0.0-unstable-2024-05-26.drv' failed with exit code 1;
       last 10 log lines:
       > [18/21] Building CXX object libunwind/src/CMakeFiles/unwind_shared_objects.dir/libunwind.cpp.o
       > FAILED: libunwind/src/CMakeFiles/unwind_shared_objects.dir/libunwind.cpp.o
       > /nix/store/2qiyg3ssivgjdah09ygx394jaiv5acqn-clang-wrapper-19.0.0-unstable-2024-05-26/bin/clang++ -D_LIBCPP_HAS_NO_PRAGMA_SYSTEM_HEADER -D_LIBUNWIND_LINK_DL_LIB -D_LIBUNWIND_LINK_PTHREAD_LIB -D__STDC_CONSTANT_MACROS -D__STDC_FORMAT_MACROS -D__STDC_LIMIT_MACROS -I/build/libunwind-src-19.0.0-unstable-2024-05-26/libunwind/include -fvisibility-inlines-hidden -Werror=date-time -Werror=unguarded-availability-new -Wall -Wextra -Wno-unused-parameter -Wwrite-strings -Wcast-qual -Wmissing-field-initializers -Wimplicit-fallthrough -Wcovered-switch-default -Wno-noexcept-type -Wnon-virtual-dtor -Wdelete-non-virtual-dtor -Wsuggest-override -Wno-comment -Wstring-conversion -fdiagnostics-color -ffunction-sections -fdata-sections -O3 -DNDEBUG -std=c++17 -fPIC -Werror=return-type -funwind-tables -nostdinc++ -D_DEBUG -UNDEBUG -D_LIBUNWIND_IS_NATIVE_ONLY -Wall -Wextra -Wnewline-eof -Wshadow -Wwrite-strings -Wno-unused-parameter -Wno-long-long -Werror=return-type -Wextra-semi -Wundef -Wunused-template -Wformat-nonliteral -Wno-user-defined-literals -Wno-covered-switch-default -Wno-suggest-override -Wno-error -pedantic -fno-rtti  -fstrict-aliasing -fno-exceptions -fno-rtti -MD -MT libunwind/src/CMakeFiles/unwind_shared_objects.dir/libunwind.cpp.o -MF libunwind/src/CMakeFiles/unwind_shared_objects.dir/libunwind.cpp.o.d -o libunwind/src/CMakeFiles/unwind_shared_objects.dir/libunwind.cpp.o -c /build/libunwind-src-19.0.0-unstable-2024-05-26/libunwind/src/libunwind.cpp
       > clang++: warning: argument unused during compilation: '-rtlib=compiler-rt' [-Wunused-command-line-argument]
       > In file included from /build/libunwind-src-19.0.0-unstable-2024-05-26/libunwind/src/libunwind.cpp:12:
       > /build/libunwind-src-19.0.0-unstable-2024-05-26/libunwind/include/libunwind.h:19:10: fatal error: 'stddef.h' file not found
       >    19 | #include <stddef.h>
       >       |          ^~~~~~~~~~
       > 1 error generated.
       > ninja: build stopped: subcommand failed.
       For full logs, run 'nix log /nix/store/fzs4mna736pixfk7vm9pb6npfz4bq7j3-libunwind-19.0.0-unstable-2024-05-26.drv'.
```
`nix-repl> :b inputs.llvmPackages_git.outputs.legacyPackages.x86_64-linux.llvmPackages_git.libunwind.overri
deAttrs (oldAttrs: { nativeBuildInputs = oldAttrs.nativeBuildInputs ++ [pkgs.llvmPackages_git.clangUseLLVM]; })`:
```
This derivation produced the following outputs:
  dev -> /nix/store/y3hqf9r16b7p7f8xi378wlnm55vx1pag-libunwind-19.0.0-unstable-2024-05-26-dev
  out -> /nix/store/m8mi75ncl7li31ycl1wh72wbfbfpwq5f-libunwind-19.0.0-unstable-2024-05-26
```
