From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: New LRPS2 libretro core (libretro/ps2)
Date: Fri, 10 Jan 2025 17:33:23 +0000
Message-ID: <372329.c2583324104@nixpkgs.nixlore.dev>
In-Reply-To: <372329@nixpkgs.nixlore.dev>
References: <372329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372329#issuecomment-2583324104
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a preliminary version here:
```nix
{
  lib,
  cmake,
  fetchFromGitHub,
  libGL,
  libGLU,
  mkLibretroCore,
  perl,
  pkg-config,
  xz,
}:
mkLibretroCore {
  core = "pcsx2";
  version = "0-unstable-2025-01-09";

  src = fetchFromGitHub {
    owner = "libretro";
    repo = "ps2";
    rev = "397b8f54b92aeffd2dd502c2c9b601305fb1de9d";
    hash = "sha256-zP4gOxAAWqgmGkilVijY2GF6awD7cbMICfxYSsI1wa0=";
    fetchSubmodules = true;
  };

  extraNativeBuildInputs = [
    cmake
    pkg-config
  ];

  extraBuildInputs = [
    libGL
    libGLU
    perl
    xz
  ];

  cmakeFlags = [
    "-DDISABLE_ADVANCE_SIMD=ON"
  ];

  makefile = "Makefile";

  meta = {
    description = "Port of PCSX2 to libretro";
    homepage = "https://github.com/libretro/lrps2";
    license = lib.licenses.gpl3Plus;
    platforms = lib.platforms.x86;
  };
}
```
It doesn't work though, and I can't figure out how to fix it:
```
In file included from /build/source/pcsx2/SPU2/defs.h:22,
                 from /build/source/pcsx2/SPU2/Global.h:23,
                 from /build/source/pcsx2/SPU2/ReverbResample.cpp:2:
/build/source/pcsx2/./GS/MultiISA.h:54:56: error: static assertion failed: This file should not be included by multi-isa shared compilation!
   54 |         #define MULTI_ISA_UNSHARED_START static_assert(0, "This file should not be included by multi-isa shared compilation!");
      |                                                        ^
/build/source/pcsx2/SPU2/ReverbResample.cpp:4:1: note: in expansion of macro 'MULTI_ISA_UNSHARED_START'
    4 | MULTI_ISA_UNSHARED_START
      | ^~~~~~~~~~~~~~~~~~~~~~~~
/build/source/pcsx2/SPU2/ReverbResample.cpp:131:46: error: 's32 ReverbDownsample(V_Core&, bool)' redeclared as different kind of entity
  131 | s32 ReverbDownsample(V_Core& core, bool right)
      |                                              ^
/build/source/pcsx2/SPU2/defs.h:446:14: note: previous declaration 's32 (* ReverbDownsample)(V_Core&, bool)'
  446 | extern s32 (*ReverbDownsample)(V_Core& core, bool right);
      |              ^~~~~~~~~~~~~~~~
/build/source/pcsx2/SPU2/ReverbResample.cpp:242:40: error: 'StereoOut32 ReverbUpsample(V_Core&)' redeclared as different kind of entity
  242 | StereoOut32 ReverbUpsample(V_Core& core)
      |                                        ^
/build/source/pcsx2/SPU2/defs.h:445:22: note: previous declaration 'StereoOut32 (* ReverbUpsample)(V_Core&)'
  445 | extern StereoOut32 (*ReverbUpsample)(V_Core& core);
      |                      ^~~~~~~~~~~~~~
[ 86%] Building CXX object pcsx2/CMakeFiles/PCSX2.dir/GS/GSRingHeap.cpp.o
[ 86%] Building CXX object pcsx2/CMakeFiles/PCSX2.dir/GS/GSState.cpp.o
make[2]: *** [pcsx2/CMakeFiles/PCSX2.dir/build.make:1462: pcsx2/CMakeFiles/PCSX2.dir/SPU2/ReverbResample.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
In file included from /build/source/pcsx2/x86/microVU.h:267,
                 from /build/source/pcsx2/x86/microVU.cpp:22:
/build/source/pcsx2/x86/microVU_Misc.inl: In function 'void mVUTBit()':
/build/source/pcsx2/x86/microVU_Misc.inl:271:13: warning: unused variable 'old' [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wno-unused-variable-Wunused-variable8;;]
  271 |         u32 old = vu1Thread.mtvuInterrupts.fetch_or(VU_Thread::InterruptFlagVUTBit, std::memory_order_release);
      |             ^~~
/build/source/pcsx2/GS/GSLocalMemory.cpp: In member function 'std::vector<GSVector2T<int> >* GSLocalMemory::GetPage2TileMap(const GIFRegTEX0&)':
/build/source/pcsx2/GS/GSLocalMemory.cpp:377:23: warning: comparison of integer expressions of different signedness: 'int' and 'unsigned int' [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wno-sign-compare-Wsign-compare8;;]
  377 |         if ((tw * th) > VM_SIZE)
make[1]: *** [CMakeFiles/Makefile2:2117: pcsx2/CMakeFiles/PCSX2.dir/all] Error 2
make: *** [Makefile:136: all] Error 2
error: builder for '/nix/store/j98qbk0ry2b98jgy3s8130gvca279dam-libretro-pcsx2-0-unstable-2025-01-09.drv' failed with exit code 2;
       last 25 log lines:
       >       |                                              ^
       > /build/source/pcsx2/SPU2/defs.h:446:14: note: previous declaration 's32 (* ReverbDownsample)(V_Core&, bool)'
       >   446 | extern s32 (*ReverbDownsample)(V_Core& core, bool right);
       >       |              ^~~~~~~~~~~~~~~~
       > /build/source/pcsx2/SPU2/ReverbResample.cpp:242:40: error: 'StereoOut32 ReverbUpsample(V_Core&)' redeclared as different kind of entity
       >   242 | StereoOut32 ReverbUpsample(V_Core& core)
       >       |                                        ^
       > /build/source/pcsx2/SPU2/defs.h:445:22: note: previous declaration 'StereoOut32 (* ReverbUpsample)(V_Core&)'
       >   445 | extern StereoOut32 (*ReverbUpsample)(V_Core& core);
       >       |                      ^~~~~~~~~~~~~~
       > [ 86%] Building CXX object pcsx2/CMakeFiles/PCSX2.dir/GS/GSRingHeap.cpp.o
       > [ 86%] Building CXX object pcsx2/CMakeFiles/PCSX2.dir/GS/GSState.cpp.o
       > make[2]: *** [pcsx2/CMakeFiles/PCSX2.dir/build.make:1462: pcsx2/CMakeFiles/PCSX2.dir/SPU2/ReverbResample.cpp.o] Error 1
       > make[2]: *** Waiting for unfinished jobs....
       > In file included from /build/source/pcsx2/x86/microVU.h:267,
       >                  from /build/source/pcsx2/x86/microVU.cpp:22:
       > /build/source/pcsx2/x86/microVU_Misc.inl: In function 'void mVUTBit()':
       > /build/source/pcsx2/x86/microVU_Misc.inl:271:13: warning: unused variable 'old' [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wno-unused-variable-Wunused-variable8;;]
       >   271 |         u32 old = vu1Thread.mtvuInterrupts.fetch_or(VU_Thread::InterruptFlagVUTBit, std::memory_order_release);
       >       |             ^~~
       > /build/source/pcsx2/GS/GSLocalMemory.cpp: In member function 'std::vector<GSVector2T<int> >* GSLocalMemory::GetPage2TileMap(const GIFRegTEX0&)':
       > /build/source/pcsx2/GS/GSLocalMemory.cpp:377:23: warning: comparison of integer expressions of different signedness: 'int' and 'unsigned int' [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wno-sign-compare-Wsign-compare8;;]
       >   377 |         if ((tw * th) > VM_SIZE)
       > make[1]: *** [CMakeFiles/Makefile2:2117: pcsx2/CMakeFiles/PCSX2.dir/all] Error 2
       > make: *** [Makefile:136: all] Error 2
       For full logs, run 'nix log /nix/store/j98qbk0ry2b98jgy3s8130gvca279dam-libretro-pcsx2-0-unstable-2025-01-09.drv'.
```
Removing the `-DDISABLE_ADVANCE_SIMD=ON` results in another issue:
```
In file included from /build/source/common/../common/VectorIntrin.h:51,
                 from /build/source/pcsx2/SPU2/../GS/GSVector.h:19,
                 from /build/source/pcsx2/SPU2/ReverbResample.cpp:1:
/nix/store/l89iqc7am6i60y8vk507zwrzxf0wcd3v-gcc-14-20241116/lib/gcc/x86_64-unknown-linux-gnu/14.2.1/include/tmmintrin.h: In member function 'GSVector4i GSVector4i::hadds16(const GSVector4i&) const':
/nix/store/l89iqc7am6i60y8vk507zwrzxf0wcd3v-gcc-14-20241116/lib/gcc/x86_64-unknown-linux-gnu/14.2.1/include/tmmintrin.h:52:1: error: inlining failed in call to 'always_inline' '__m128i _mm_hadds_epi16(__m128i, __m128i)': target specific option mismatch
   52 | _mm_hadds_epi16 (__m128i __X, __m128i __Y)
      | ^~~~~~~~~~~~~~~
In file included from /build/source/pcsx2/SPU2/../GS/GSVector.h:116:
/build/source/pcsx2/SPU2/../GS/GSVector4i.h:798:58: note: called from here
  798 |                 return GSVector4i(_mm_hadds_epi16(m, v.m));
      |                                                          ^
[ 84%] Building CXX object pcsx2/CMakeFiles/PCSX2.dir/GS/GSRingHeap.cpp.o
make[2]: *** [pcsx2/CMakeFiles/PCSX2.dir/build.make:1504: pcsx2/CMakeFiles/PCSX2.dir/SPU2/ReverbResample.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
In file included from /build/source/pcsx2/x86/microVU.h:267,
                 from /build/source/pcsx2/x86/microVU.cpp:22:
/build/source/pcsx2/x86/microVU_Misc.inl: In function 'void mVUTBit()':
/build/source/pcsx2/x86/microVU_Misc.inl:271:13: warning: unused variable 'old' [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wno-unused-variable-Wunused-variable8;;]
  271 |         u32 old = vu1Thread.mtvuInterrupts.fetch_or(VU_Thread::InterruptFlagVUTBit, std::memory_order_release);
      |             ^~~
In file included from /build/source/common/../common/VectorIntrin.h:52,
                 from /build/source/common/../common/FPControl.h:9,
                 from /build/source/pcsx2/./Config.h:24,
                 from /build/source/pcsx2/./Memory.h:18,
                 from /build/source/pcsx2/./SaveState.h:22,
                 from /build/source/pcsx2/GS/GS.h:19,
                 from /build/source/pcsx2/GS/GSDrawingContext.cpp:16:
/nix/store/l89iqc7am6i60y8vk507zwrzxf0wcd3v-gcc-14-20241116/lib/gcc/x86_64-unknown-linux-gnu/14.2.1/include/smmintrin.h: In member function 'GSVector4 GSVector4::round() const [with int mode = 9]':
/nix/store/l89iqc7am6i60y8vk507zwrzxf0wcd3v-gcc-14-20241116/lib/gcc/x86_64-unknown-linux-gnu/14.2.1/include/smmintrin.h:125:1: error: inlining failed in call to 'always_inline' '__m128 _mm_round_ps(__m128, int)': target specific option mismatch
  125 | _mm_round_ps (__m128 __V, const int __M)
      | ^~~~~~~~~~~~
In file included from /build/source/pcsx2/GS/GSVector.h:117,
                 from /build/source/pcsx2/GS/GSLocalMemory.h:19,
                 from /build/source/pcsx2/GS/GSDrawingContext.h:21,
                 from /build/source/pcsx2/GS/GSDrawingContext.cpp:17:
/build/source/pcsx2/GS/GSVector4.h:269:24: note: called from here
  269 |                 return GSVector4(_mm_round_ps(m, mode));
      |                        ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
make[2]: *** [pcsx2/CMakeFiles/PCSX2.dir/build.make:1574: pcsx2/CMakeFiles/PCSX2.dir/GS/GSDrawingContext.cpp.o] Error 1
/build/source/pcsx2/GS/GSLocalMemory.cpp: In member function 'std::vector<GSVector2T<int> >* GSLocalMemory::GetPage2TileMap(const GIFRegTEX0&)':
/build/source/pcsx2/GS/GSLocalMemory.cpp:377:23: warning: comparison of integer expressions of different signedness: 'int' and 'unsigned int' [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wno-sign-compare-Wsign-compare8;;]
  377 |         if ((tw * th) > VM_SIZE)
In file included from /build/source/common/../common/VectorIntrin.h:52,
                 from /build/source/pcsx2/GS/GSVector.h:19,
                 from /build/source/pcsx2/GS/GSRegs.h:37,
                 from /build/source/pcsx2/GS/GSClut.h:18,
                 from /build/source/pcsx2/GS/GSClut.cpp:18:
/nix/store/l89iqc7am6i60y8vk507zwrzxf0wcd3v-gcc-14-20241116/lib/gcc/x86_64-unknown-linux-gnu/14.2.1/include/smmintrin.h: In member function 'GSVector4i GSVector4i::blend8(const GSVector4i&, const GSVector4i&) const':
/nix/store/l89iqc7am6i60y8vk507zwrzxf0wcd3v-gcc-14-20241116/lib/gcc/x86_64-unknown-linux-gnu/14.2.1/include/smmintrin.h:179:1: error: inlining failed in call to 'always_inline' '__m128i _mm_blendv_epi8(__m128i, __m128i, __m128i)': target specific option mismatch
  179 | _mm_blendv_epi8 (__m128i __X, __m128i __Y, __m128i __M)
      | ^~~~~~~~~~~~~~~
In file included from /build/source/pcsx2/GS/GSVector.h:116:
/build/source/pcsx2/GS/GSVector4i.h:397:62: note: called from here
  397 |                 return GSVector4i(_mm_blendv_epi8(m, a, mask));
      |                                                              ^
/nix/store/l89iqc7am6i60y8vk507zwrzxf0wcd3v-gcc-14-20241116/lib/gcc/x86_64-unknown-linux-gnu/14.2.1/include/smmintrin.h:179:1: error: inlining failed in call to 'always_inline' '__m128i _mm_blendv_epi8(__m128i, __m128i, __m128i)': target specific option mismatch
  179 | _mm_blendv_epi8 (__m128i __X, __m128i __Y, __m128i __M)
      | ^~~~~~~~~~~~~~~
/build/source/pcsx2/GS/GSVector4i.h:397:62: note: called from here
  397 |                 return GSVector4i(_mm_blendv_epi8(m, a, mask));
      |                                                              ^
make[2]: *** [pcsx2/CMakeFiles/PCSX2.dir/build.make:1560: pcsx2/CMakeFiles/PCSX2.dir/GS/GSClut.cpp.o] Error 1
In file included from /build/source/common/../common/VectorIntrin.h:52,
                 from /build/source/common/../common/FPControl.h:9,
                 from /build/source/pcsx2/./Config.h:24,
                 from /build/source/pcsx2/./Memory.h:18,
                 from /build/source/pcsx2/./SaveState.h:22,
                 from /build/source/pcsx2/GS/GS.h:19,
                 from /build/source/pcsx2/GS/GSLocalMemory.cpp:18:
/nix/store/l89iqc7am6i60y8vk507zwrzxf0wcd3v-gcc-14-20241116/lib/gcc/x86_64-unknown-linux-gnu/14.2.1/include/smmintrin.h: In member function 'bool GSVector4i::eq(const GSVector4i&) const':
/nix/store/l89iqc7am6i60y8vk507zwrzxf0wcd3v-gcc-14-20241116/lib/gcc/x86_64-unknown-linux-gnu/14.2.1/include/smmintrin.h:67:1: error: inlining failed in call to 'always_inline' 'int _mm_testz_si128(__m128i, __m128i)': target specific option mismatch
   67 | _mm_testz_si128 (__m128i __M, __m128i __V)
      | ^~~~~~~~~~~~~~~
In file included from /build/source/pcsx2/GS/GSVector.h:116,
                 from /build/source/pcsx2/GS/GSLocalMemory.h:19,
                 from /build/source/pcsx2/GS/GSLocalMemory.cpp:19:
/build/source/pcsx2/GS/GSVector4i.h:930:39: note: called from here
  930 |                 return _mm_testz_si128(t, t) != 0;
      |                        ~~~~~~~~~~~~~~~^~~~~~
/nix/store/l89iqc7am6i60y8vk507zwrzxf0wcd3v-gcc-14-20241116/lib/gcc/x86_64-unknown-linux-gnu/14.2.1/include/smmintrin.h:67:1: error: inlining failed in call to 'always_inline' 'int _mm_testz_si128(__m128i, __m128i)': target specific option mismatch
   67 | _mm_testz_si128 (__m128i __M, __m128i __V)
      | ^~~~~~~~~~~~~~~
/build/source/pcsx2/GS/GSVector4i.h:930:39: note: called from here
  930 |                 return _mm_testz_si128(t, t) != 0;
      |                        ~~~~~~~~~~~~~~~^~~~~~
make[2]: *** [pcsx2/CMakeFiles/PCSX2.dir/build.make:1588: pcsx2/CMakeFiles/PCSX2.dir/GS/GSLocalMemory.cpp.o] Error 1
In file included from /build/source/common/../common/VectorIntrin.h:52,
                 from /build/source/common/../common/FPControl.h:9,
                 from /build/source/pcsx2/./Config.h:24,
                 from /build/source/pcsx2/./Memory.h:18,
                 from /build/source/pcsx2/./SaveState.h:22,
                 from /build/source/pcsx2/GS/GS.h:19,
                 from /build/source/pcsx2/GS/GS.cpp:20:
/nix/store/l89iqc7am6i60y8vk507zwrzxf0wcd3v-gcc-14-20241116/lib/gcc/x86_64-unknown-linux-gnu/14.2.1/include/smmintrin.h: In member function 'GSVector4i GSVector4i::min_u32(const GSVector4i&) const':
/nix/store/l89iqc7am6i60y8vk507zwrzxf0wcd3v-gcc-14-20241116/lib/gcc/x86_64-unknown-linux-gnu/14.2.1/include/smmintrin.h:312:1: error: inlining failed in call to 'always_inline' '__m128i _mm_min_epu32(__m128i, __m128i)': target specific option mismatch
  312 | _mm_min_epu32 (__m128i __X, __m128i __Y)
      | ^~~~~~~~~~~~~
In file included from /build/source/pcsx2/GS/GSVector.h:116,
                 from /build/source/pcsx2/GS/GSRegs.h:37,
                 from /build/source/pcsx2/GS/GSUtil.h:19,
                 from /build/source/pcsx2/GS/GS.cpp:21:
/build/source/pcsx2/GS/GSVector4i.h:353:54: note: called from here
  353 |                 return GSVector4i(_mm_min_epu32(m, a));
      |                                                      ^
/nix/store/l89iqc7am6i60y8vk507zwrzxf0wcd3v-gcc-14-20241116/lib/gcc/x86_64-unknown-linux-gnu/14.2.1/include/smmintrin.h:312:1: error: inlining failed in call to 'always_inline' '__m128i _mm_min_epu32(__m128i, __m128i)': target specific option mismatch
  312 | _mm_min_epu32 (__m128i __X, __m128i __Y)
      | ^~~~~~~~~~~~~
/build/source/pcsx2/GS/GSVector4i.h:353:54: note: called from here
  353 |                 return GSVector4i(_mm_min_epu32(m, a));
      |                                                      ^
make[2]: *** [pcsx2/CMakeFiles/PCSX2.dir/build.make:1546: pcsx2/CMakeFiles/PCSX2.dir/GS/GS.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:2108: pcsx2/CMakeFiles/PCSX2.dir/all] Error 2
make: *** [Makefile:136: all] Error 2
error: builder for '/nix/store/4imq1yfzkzlzq84nxix7fazmply80d0r-libretro-pcsx2-0-unstable-2025-01-09.drv' failed with exit code 2;
       last 25 log lines:
       >                  from /build/source/pcsx2/./Config.h:24,
       >                  from /build/source/pcsx2/./Memory.h:18,
       >                  from /build/source/pcsx2/./SaveState.h:22,
       >                  from /build/source/pcsx2/GS/GS.h:19,
       >                  from /build/source/pcsx2/GS/GS.cpp:20:
       > /nix/store/l89iqc7am6i60y8vk507zwrzxf0wcd3v-gcc-14-20241116/lib/gcc/x86_64-unknown-linux-gnu/14.2.1/include/smmintrin.h: In member function 'GSVector4i GSVector4i::min_u32(const GSVector4i&) const':
       > /nix/store/l89iqc7am6i60y8vk507zwrzxf0wcd3v-gcc-14-20241116/lib/gcc/x86_64-unknown-linux-gnu/14.2.1/include/smmintrin.h:312:1: error: inlining failed in call to 'always_inline' '__m128i _mm_min_epu32(__m128i, __m128i)': target specific option mismatch
       >   312 | _mm_min_epu32 (__m128i __X, __m128i __Y)
       >       | ^~~~~~~~~~~~~
       > In file included from /build/source/pcsx2/GS/GSVector.h:116,
       >                  from /build/source/pcsx2/GS/GSRegs.h:37,
       >                  from /build/source/pcsx2/GS/GSUtil.h:19,
       >                  from /build/source/pcsx2/GS/GS.cpp:21:
       > /build/source/pcsx2/GS/GSVector4i.h:353:54: note: called from here
       >   353 |                 return GSVector4i(_mm_min_epu32(m, a));
       >       |                                                      ^
       > /nix/store/l89iqc7am6i60y8vk507zwrzxf0wcd3v-gcc-14-20241116/lib/gcc/x86_64-unknown-linux-gnu/14.2.1/include/smmintrin.h:312:1: error: inlining failed in call to 'always_inline' '__m128i _mm_min_epu32(__m128i, __m128i)': target specific option mismatch
       >   312 | _mm_min_epu32 (__m128i __X, __m128i __Y)
       >       | ^~~~~~~~~~~~~
       > /build/source/pcsx2/GS/GSVector4i.h:353:54: note: called from here
       >   353 |                 return GSVector4i(_mm_min_epu32(m, a));
       >       |                                                      ^
       > make[2]: *** [pcsx2/CMakeFiles/PCSX2.dir/build.make:1546: pcsx2/CMakeFiles/PCSX2.dir/GS/GS.cpp.o] Error 1
       > make[1]: *** [CMakeFiles/Makefile2:2108: pcsx2/CMakeFiles/PCSX2.dir/all] Error 2
       > make: *** [Makefile:136: all] Error 2
       For full logs, run 'nix log /nix/store/4imq1yfzkzlzq84nxix7fazmply80d0r-libretro-pcsx2-0-unstable-2025-01-09.drv'.
```
So help is appreciate here.
