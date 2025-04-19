From: "dinckelman" <dinckelman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: mupen64plus
Date: Sat, 19 Apr 2025 19:16:10 +0000
Message-ID: <400154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/400154
X-GitHub-Login: dinckelman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

Add mupen64plus, for example:

`nix run nixpkgs#mupen64plus`
or
`environment.systemPackages = with pkgs; [ mupen64plus ];`

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output
```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/xvlyggw2b0xvyk54gipnxdycp61qrzpw-mupen64plus-bundle-src-2.6.0.tar.gz
source root is mupen64plus-bundle-src-2.6.0
setting SOURCE_DATE_EPOCH to timestamp 1721009912 of file "mupen64plus-bundle-src-2.6.0/source/mupen64plus-video-glide64mk2/todo!.txt"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
************************************ Building core library
make: Entering directory '/build/mupen64plus-bundle-src-2.6.0/source/mupen64plus-core/projects/unix'
rm -f -r _obj _obj libmupen64plus.so.2.0.0 libmupen64plus.so.2 ../../src/asm_defines/asm_defines_*.h
make: Leaving directory '/build/mupen64plus-bundle-src-2.6.0/source/mupen64plus-core/projects/unix'
make: Entering directory '/build/mupen64plus-bundle-src-2.6.0/source/mupen64plus-core/projects/unix'
    CC  _obj/api/callbacks.o
    CC  _obj/api/common.o
    CC  _obj/api/config.o
    CC  _obj/api/debugger.o
    CC  _obj/api/frontend.o
    CC  _obj/api/vidext.o
    CC  _obj/backends/api/video_capture_backend.o
    CC  _obj/backends/plugins_compat/audio_plugin_compat.o
    CC  _obj/backends/plugins_compat/input_plugin_compat.o
    CC  _obj/backends/clock_ctime_plus_delta.o
    CC  _obj/backends/dummy_video_capture.o
    CC  _obj/backends/file_storage.o
    CC  _obj/device/cart/cart.o
    CC  _obj/device/cart/af_rtc.o
    CC  _obj/device/cart/cart_rom.o
    CC  _obj/device/cart/eeprom.o
    CC  _obj/device/cart/flashram.o
    CC  _obj/device/cart/is_viewer.o
    CC  _obj/device/cart/sram.o
    CC  _obj/device/controllers/game_controller.o
    CC  _obj/device/controllers/vru_controller.o
    CC  _obj/device/controllers/paks/biopak.o
    CC  _obj/device/controllers/paks/mempak.o
    CC  _obj/device/controllers/paks/rumblepak.o
    CC  _obj/device/controllers/paks/transferpak.o
    CC  _obj/device/dd/dd_controller.o
    CC  _obj/device/dd/disk.o
    CC  _obj/device/device.o
    CC  _obj/device/gb/gb_cart.o
    CC  _obj/device/gb/mbc3_rtc.o
    CC  _obj/device/gb/m64282fp.o
    CC  _obj/device/memory/memory.o
    CC  _obj/device/pif/bootrom_hle.o
    CC  _obj/device/pif/cic.o
    CC  _obj/device/pif/n64_cic_nus_6105.o
    CC  _obj/device/pif/pif.o
    CC  _obj/device/r4300/cached_interp.o
    CC  _obj/device/r4300/cp0.o
    CC  _obj/device/r4300/cp1.o
[01m[K../../src/device/r4300/cp1.c:[m[K In function '[01m[Kset_fpr_pointers[m[K':
[01m[K../../src/device/r4300/cp1.c:113:76:[m[K [01;35m[Kwarning: [m[Ksuggest parentheses around arithmetic in operand of '[01m[K^[m[K' [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wno-parentheses-Wparentheses]8;;[m[K]
  113 |             (r4300_cp1_regs_simple(cp1))[i] = &cp1->regs[i & ~1].float32[[01;35m[Ki & 1[m[K ^ DOUBLE_HALF_XOR];
      |                                                                          [01;35m[K~~^~~[m[K
    CC  _obj/device/r4300/cp2.o
    CC  _obj/device/r4300/idec.o
    CC  _obj/device/r4300/interrupt.o
    CC  _obj/device/r4300/pure_interp.o
    CC  _obj/device/r4300/r4300_core.o
    CC  _obj/device/r4300/tlb.o
    CC  _obj/device/rcp/ai/ai_controller.o
    CC  _obj/device/rcp/mi/mi_controller.o
    CC  _obj/device/rcp/pi/pi_controller.o
    CC  _obj/device/rcp/rdp/fb.o
    CC  _obj/device/rcp/rdp/rdp_core.o
    CC  _obj/device/rcp/ri/ri_controller.o
    CC  _obj/device/rcp/rsp/rsp_core.o
    CC  _obj/device/rcp/si/si_controller.o
    CC  _obj/device/rcp/vi/vi_controller.o
    CC  _obj/device/rdram/rdram.o
    CC  _obj/main/main.o
    CC  _obj/main/util.o
    CC  _obj/main/cheat.o
    CC  _obj/main/eventloop.o
In file included from [01m[K../../src/main/eventloop.c:24[m[K:
[01m[K/nix/store/vjrb1ayf85l4b7xr21fi9kkdgxrk4fnc-sdl2-compat-2.32.52-dev/include/SDL2/SDL_syswm.h:68:10:[m[K [01;31m[Kfatal error: [m[KX11/Xlib.h: No such file or directory
   68 | #include [01;31m[K<X11/Xlib.h>[m[K
      |          [01;31m[K^~~~~~~~~~~~[m[K
compilation terminated.
make: *** [Makefile:862: _obj/main/eventloop.o] Error 1
make: Leaving directory '/build/mupen64plus-bundle-src-2.6.0/source/mupen64plus-core/projects/unix'
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.1-zen1, NixOS, 25.05 (Warbler), 25.05.20250417.b024ced`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.92.0-pre20250118-0795280`

### Notify maintainers

@svanderburg

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/400154
