From: "Nanotwerp" <Nanotwerp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_git: update to 19.0.0-unstable-2024-06-12
Date: Tue, 21 May 2024 08:25:45 +0000
Message-ID: <304141.c2122056011@nixpkgs.nixlore.dev>
In-Reply-To: <304141@nixpkgs.nixlore.dev>
References: <304141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304141#issuecomment-2122056011
X-GitHub-Login: Nanotwerp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears that `libcxx` fails to build.
```
FAILED: libcxxabi/src/CMakeFiles/cxxabi_static_objects.dir/cxa_virtual.cpp.o 
/nix/store/19sfx69d3inys39h88m2b045sasln0dv-clang-wrapper-19.0.0-unstable-2024-05-14/bin/clang++ -DHAVE___CXA_THREAD_ATEXIT_IMPL -DLIBCXX_BUILDING_LIBCXXABI -D_LIBCPP_BUILDING_LIBRARY -D_LIBCPP_HAS_NO_PRAGMA_SYSTEM_HEADER -D_LIBCXXABI_BUILDING_LIBRARY -D_LIBCXXABI_LINK_PTHREAD_LIB -D__STDC_CONSTANT_MACROS -D__STDC_FORMAT_MACROS -D__STDC_LIMIT_MACROS -I/build/libcxx-src-19.0.0-unstable-2024-05-14/libcxxabi/../libcxx/src -I/build/libcxx-src-19.0.0-unstable-2024-05-14/runtimes/build/include/c++/v1 -I/build/libcxx-src-19.0.0-unstable-2024-05-14/libcxxabi/include -fvisibility-inlines-hidden -Wall -Wextra -Wno-unused-parameter -Wwrite-strings -Wcast-qual -Wmissing-field-initializers -Wno-noexcept-type -Wnon-virtual-dtor -Wdelete-non-virtual-dtor -Wsuggest-override -Wno-comment -fdiagnostics-color  -O3 -DNDEBUG -std=c++23 -nostdinc++ -fstrict-aliasing -funwind-tables -D_DEBUG -UNDEBUG -Wall -Wextra -Wnewline-eof -Wshadow -Wwrite-strings -Wno-unused-parameter -Wno-long-long -Werror=return-type -Wextra-semi -Wundef -Wunused-template -Wformat-nonliteral -Wno-user-defined-literals -Wno-covered-switch-default -Wno-suggest-override -Wno-error -MD -MT libcxxabi/src/CMakeFiles/cxxabi_static_objects.dir/cxa_virtual.cpp.o -MF libcxxabi/src/CMakeFiles/cxxabi_static_objects.dir/cxa_virtual.cpp.o.d -o libcxxabi/src/CMakeFiles/cxxabi_static_objects.dir/cxa_virtual.cpp.o -c /build/libcxx-src-19.0.0-unstable-2024-05-14/libcxxabi/src/cxa_virtual.cpp
clang++: warning: argument unused during compilation: '-rtlib=compiler-rt' [-Wunused-command-line-argument]
In file included from /build/libcxx-src-19.0.0-unstable-2024-05-14/libcxxabi/src/cxa_virtual.cpp:9:
In file included from /build/libcxx-src-19.0.0-unstable-2024-05-14/runtimes/build/include/c++/v1/cxxabi.h:17:
/build/libcxx-src-19.0.0-unstable-2024-05-14/runtimes/build/include/c++/v1/stddef.h:35:15: fatal error: 'stddef.h' file not found
   35 | #include_next <stddef.h>
      |               ^~~~~~~~~~
1 error generated.
```
I tested this by overlaying the `llvmPackages_git` attribute set to be that of your branch, instead of `19.0.0-unstable-2024-04-07`.
