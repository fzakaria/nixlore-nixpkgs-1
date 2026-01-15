From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libhwy: 1.0.7 -> 1.3.0, gcc15: backport aarch64 ICE on vreg split
Date: Thu, 15 Jan 2026 18:59:10 +0000
Message-ID: <320616.c3756395170@nixpkgs.nixlore.dev>
In-Reply-To: <320616@nixpkgs.nixlore.dev>
References: <320616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320616#issuecomment-3756395170
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Btw, I figured out this is a GCC bug. [google/highway#2250](https://github.com/google/highway/issues/2250)
>
> This fixes it for my Ampere desktop:
>
> ```
>     ++ lib.optionals (stdenv.hostPlatform.isAarch64 && stdenv.cc.isGNU) [
>       # Workaround for a GCC bug https://github.com/google/highway/issues/2250
>       (lib.cmakeFeature "CMAKE_CXX_FLAGS_RELEASE" "-O2")
>     ]
> ```
This has been working for me until recently. Now, an even worse error is occurring:
```
libhwy> FAILED: [code=1] CMakeFiles/random_test.dir/hwy/contrib/random/random_test.cc.o
libhwy> /nix/store/484f8q8xa48icqgdq9b67vhq8clcqjy9-gcc-wrapper-15.2.0/bin/g++ -DHWY_STATIC_DEFINE -I/build/source -isystem /nix/store/3fngz3l2qk48gjdcqqbrnl410wyh82w2-gtest-1.17.0-dev/include -O2 -std=c++17 -fPIE -fvisibility=hidden -fvisibility-inlines-hidden -Wno-builtin-macro-redefined -D__DATE__=\"redacted\" -D__TIMESTAMP__=\"redacted\" -D__TIME__=\"redacted\" -fmerge-all-constants -Wall -Wextra -Wconversion -Wsign-conversion -Wvla -Wnon-virtual-dtor -Wcast-align -fmath-errno -fno-exceptions -Wno-psabi -DHWY_IS_TEST=1 -MD -MT CMakeFiles/random_test.dir/hwy/contrib/random/random_test.cc.o -MF CMakeFiles/random_test.dir/hwy/contrib/random/random_test.cc.o.d -o CMakeFiles/random_test.dir/hwy/contrib/random/random_test.cc.o -c /build/source/hwy/contrib/random/random_test.cc
libhwy> In file included from /build/source/hwy/contrib/random/random_test.cc:19,
libhwy>                  from /build/source/hwy/foreach_target.h:196,
libhwy>                  from /build/source/hwy/contrib/random/random_test.cc:17:
libhwy> /build/source/hwy/contrib/random/random-inl.h: In constructor 'hwy::N_SVE::VectorXoshiro::VectorXoshiro(uint64_t, uint64_t)':
libhwy> /build/source/hwy/contrib/random/random-inl.h:199:3: error: unrecognizable insn:
libhwy>   199 |   }
libhwy>       |   ^
libhwy> (insn 35 7 36 2 (set (reg:TI 163 [ D.337642 ])
libhwy>         (subreg:TI (const_vector:V2DI [
libhwy>                     (const_int 4 [0x4])
libhwy>                     (const_poly_int:DI [2, 2])
libhwy>                 ]) 0)) "/build/source/hwy/contrib/random/random-inl.h":183:9 -1
libhwy>      (nil))
libhwy> during RTL pass: vregs
libhwy> /build/source/hwy/contrib/random/random-inl.h:199:3: internal compiler error: in extract_insn, at recog.cc:2882
libhwy> 0x219bd5b diagnostic_context::diagnostic_impl(rich_location*, diagnostic_metadata const*, diagnostic_option_id, char const*, std::__va_list*, diagnostic_t)
libhwy>         ???:0
libhwy> 0x21aedf7 internal_error(char const*, ...)
libhwy>         ???:0
libhwy> 0x7f154f fancy_abort(char const*, int, char const*)
libhwy>         ???:0
libhwy> 0x7ef277 _fatal_insn(char const*, rtx_def const*, char const*, int, char const*)
libhwy>         ???:0
libhwy> 0x7ef2a3 _fatal_insn_not_found(rtx_def const*, char const*, int, char const*)
libhwy>         ???:0
libhwy> 0xfd618f extract_insn(rtx_insn*)
libhwy>         ???:0
libhwy> 0xce126f (anonymous namespace)::pass_instantiate_virtual_regs::execute(function*)
libhwy>         ???:0
libhwy> Please submit a full bug report, with preprocessed source (by using -freport-bug).
libhwy> Please include the complete backtrace with any bug report.
libhwy> See <https://gcc.gnu.org/bugs/> for instructions.
```
Disabling the tests on aarch64-linux has gotten it to complete. Packages which depend on libhwy continue to function fine.
