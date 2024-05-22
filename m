From: "Nanotwerp" <Nanotwerp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_git: update to 19.0.0-unstable-2024-06-12
Date: Wed, 22 May 2024 05:47:47 +0000
Message-ID: <304141.c2123913362@nixpkgs.nixlore.dev>
In-Reply-To: <304141@nixpkgs.nixlore.dev>
References: <304141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304141#issuecomment-2123913362
X-GitHub-Login: Nanotwerp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > > It appears that `libcxx` fails to build.
> > >
> > >
> > > Yeah, I noticed that as well when I got the chance to try building this morning. Not sure why it broke, I'll take a look at it later today when I have time.
> >
> >
> > I have no idea about the build internals of `LLVM`, but the issue could _possibly_ be due to [this commit](https://github.com/llvm/llvm-project/commit/3c4b673af05f53e8a4d1a382b5c86367ea512c9e).
>
> I don't think that would cause this issue since that was committed on April 11th. This PR was created on April 14th and built in that revision without this error. It's something more recent.

Ah, I see!

I fear it also fails for `libunwind` too, for the same reason:
```
[1/21] Building CXX object libunwind/src/CMakeFiles/unwind_shared_objects.dir/Unwind-EHABI.cpp.o
clang++: warning: argument unused during compilation: '-rtlib=compiler-rt' [-Wunused-command-line-argument]
[2/21] Building CXX object libunwind/src/CMakeFiles/unwind_static_objects.dir/Unwind-EHABI.cpp.o
clang++: warning: argument unused during compilation: '-rtlib=compiler-rt' [-Wunused-command-line-argument]
[3/21] Building C object libunwind/src/CMakeFiles/unwind_shared_objects.dir/Unwind-sjlj.c.o
FAILED: libunwind/src/CMakeFiles/unwind_shared_objects.dir/Unwind-sjlj.c.o 
/nix/store/19sfx69d3inys39h88m2b045sasln0dv-clang-wrapper-19.0.0-unstable-2024-05-14/bin/clang -D_LIBCPP_HAS_NO_PRAGMA_SYSTEM_HEADER -D_LIBUNWIND_LINK_DL_LIB -D_LIBUNWIND_LINK_PTHREAD_LIB -D__STDC_CONSTANT_MACROS -D__STDC_FORMAT_MACROS -D__STDC_LIMIT_MACROS -I/build/libunwind-src-19.0.0-unstable-2024-05-14/libunwind/include -Wall -Wextra -Wno-unused-parameter -Wwrite-strings -Wcast-qual -Wmissing-field-initializers -Wno-comment -fdiagnostics-color -O3 -DNDEBUG -fPIC -Werror=return-type -funwind-tables -nostdinc++ -D_DEBUG -UNDEBUG -D_LIBUNWIND_IS_NATIVE_ONLY -Wall -Wextra -Wnewline-eof -Wshadow -Wwrite-strings -Wno-unused-parameter -Wno-long-long -Werror=return-type -Wextra-semi -Wundef -Wunused-template -Wformat-nonliteral -Wno-user-defined-literals -Wno-covered-switch-default -Wno-suggest-override -Wno-error -pedantic -fno-rtti -std=c99 -MD -MT libunwind/src/CMakeFiles/unwind_shared_objects.dir/Unwind-sjlj.c.o -MF libunwind/src/CMakeFiles/unwind_shared_objects.dir/Unwind-sjlj.c.o.d -o libunwind/src/CMakeFiles/unwind_shared_objects.dir/Unwind-sjlj.c.o -c /build/libunwind-src-19.0.0-unstable-2024-05-14/libunwind/src/Unwind-sjlj.c
clang: warning: argument unused during compilation: '-rtlib=compiler-rt' [-Wunused-command-line-argument]
In file included from /build/libunwind-src-19.0.0-unstable-2024-05-14/libunwind/src/Unwind-sjlj.c:12:
/build/libunwind-src-19.0.0-unstable-2024-05-14/libunwind/include/unwind.h:19:10: fatal error: 'stddef.h' file not found
   19 | #include <stddef.h>
      |          ^~~~~~~~~~
1 error generated.
```
I'm able to get `libcxx` to compile by adding `llvmPackages_git.clangUseLLVM` as a `nativeBuildInput`, but I'm having issues with overriding `libunwind` to apply the same fix.
