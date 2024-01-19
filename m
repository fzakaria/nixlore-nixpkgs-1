From: "fmahnke" <fmahnke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: libretro.mupen64plus
Date: Fri, 19 Jan 2024 18:03:16 +0000
Message-ID: <282111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282111
X-GitHub-Login: fmahnke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. nix build -vv -L .#libretro.mupen64plus

### Build log
```
g++  -DHAVE_THR_AL -DGRANITE_VULKAN_MT -DHAVE_PARALLEL_RDP -I./mupen64plus-rsp-paraLLEl/arch/simd/rsp -I./mupen64plus-rsp-paraLLEl/lightning/include -DHAVE_PARALLEL_RSP -DPARALLEL_INTEGRATION -fvisibility-inlines-hidden -std=gnu++11 -D_CRT_SECURE_NO_WARNINGS -O3 -DNDEBUG -fsigned-char -ffast-math -fno-strict-aliasing -fomit-frame-pointer -fvisibility=hidden -fcommon -DOS_LINUX -I./mupen64plus-core/subprojects/md5 -DARCH_MIN_SSE2 -msse -msse2 -DHAVE_LLE -D__STDC_CONSTANT_MACROS -D__STDC_LIMIT_MACROS -D__LIBRETRO__ -DUSE_FILE32API -DM64P_PLUGIN_API -DM64P_CORE_PROTOTYPES -D_ENDUSER_RELEASE -DSINC_LOWER_QUALITY -DTXFILTER_LIB -D__VEC4_OPT -DMUPENPLUSAPI -I./custom -I./custom/mupen64plus-core -I./custom/android/include -I./custom/GLideN64 -I./GLideN64/src -I./GLideN64/src/osal -I./mupen64plus-core/src -I./mupen64plus-core/src/api -I./custom/mupen64plus-core/plugin/audio_libretro -I./libretro-common/include -I./libretro -I./GLideN64/src/inc -I./custom/dependencies/libpng -I./mupen64plus-core/subprojects/minizip -I./xxHash -I./custom/dependencies/libzlib -I./mupen64plus-video-paraLLEl/parallel-rdp/parallel-rdp -I./mupen64plus-video-paraLLEl/parallel-rdp/volk -I./mupen64plus-video-paraLLEl/parallel-rdp/vulkan -I./mupen64plus-video-paraLLEl/parallel-rdp/vulkan-headers/include -I./mupen64plus-video-paraLLEl/parallel-rdp/util  -fPIC  -DCORE -DHAVE_OPENGL -DNEW_DYNAREC=2 -DDYNAREC -I./mupen64plus-core/src/asm_defines/ -c mupen64plus-rsp-paraLLEl/rsp_disasm.cpp -o mupen64plus-rsp-paraLLEl/rsp_disasm.o
In file included from mupen64plus-rsp-paraLLEl/rsp_disasm.cpp:1:
mupen64plus-rsp-paraLLEl/rsp_disasm.hpp:8:25: error: 'uint32_t' was not declared in this scope
    8 | std::string disassemble(uint32_t pc, uint32_t instr);
      |                         ^~~~~~~~
mupen64plus-rsp-paraLLEl/rsp_disasm.hpp:5:1: note: 'uint32_t' is defined in header '<cstdint>'; did you forget to '#include <cstdint>'?
    4 | #include <string>
  +++ |+#include <cstdint>
    5 |
mupen64plus-rsp-paraLLEl/rsp_disasm.hpp:8:38: error: 'uint32_t' was not declared in this scope
    8 | std::string disassemble(uint32_t pc, uint32_t instr);
      |                                      ^~~~~~~~
mupen64plus-rsp-paraLLEl/rsp_disasm.hpp:8:38: note: 'uint32_t' is defined in header '<cstdint>'; did you forget to '#include <cstdint>'?
mupen64plus-rsp-paraLLEl/rsp_disasm.cpp:30:13: error: redefinition of 'std::string RSP::disassemble'
   30 | std::string disassemble(uint32_t pc, uint32_t instr)
      |             ^~~~~~~~~~~
mupen64plus-rsp-paraLLEl/rsp_disasm.hpp:8:13: note: 'std::string RSP::disassemble' previously declared here
    8 | std::string disassemble(uint32_t pc, uint32_t instr);
      |             ^~~~~~~~~~~
mupen64plus-rsp-paraLLEl/rsp_disasm.cpp:30:25: error: 'uint32_t' was not declared in this scope
   30 | std::string disassemble(uint32_t pc, uint32_t instr)
      |                         ^~~~~~~~
mupen64plus-rsp-paraLLEl/rsp_disasm.cpp:3:1: note: 'uint32_t' is defined in header '<cstdint>'; did you forget to '#include <cstdint>'?
    2 | #include <assert.h>
  +++ |+#include <cstdint>
    3 |
mupen64plus-rsp-paraLLEl/rsp_disasm.cpp:30:38: error: 'uint32_t' was not declared in this scope
   30 | std::string disassemble(uint32_t pc, uint32_t instr)
      |                                      ^~~~~~~~
mupen64plus-rsp-paraLLEl/rsp_disasm.cpp:30:38: note: 'uint32_t' is defined in header '<cstdint>'; did you forget to '#include <cstdint>'?
make: *** [Makefile:673: mupen64plus-rsp-paraLLEl/rsp_disasm.o] Error 1
```
### Additional context

Fails under master with latest upstream commit 98c321b. I've opened issue [515](https://github.com/libretro/mupen64plus-libretro-nx/issues/515) there. In the meantime, [this change](https://github.com/NixOS/nixpkgs/compare/master...fmahnke:nixpkgs:mupen64-gcc13?expand=1) allows the build to finish successfully.

### Notify maintainers

@aanderse @edwtjo @MP2E @thiagokokada @hrdinka

### Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.0-next-20240112, NixOS, 24.05 (Uakari), 24.05.20240117.842d9d8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos, nixos-unstable"`
 - channels(boss): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/282111
