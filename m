From: "ca5ua1" <ca5ua1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: retroarchFull (libretro-mednafen-snes-unstable)
Date: Wed, 01 Nov 2023 04:40:37 +0000
Message-ID: <264733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264733
X-GitHub-Login: ca5ua1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build retroarchFull at nixos-unstable (alongside retroarch-joypad-autoconfig retroarch-assets)

### Build log
```
➤ sudo nixos-rebuild switch --flake ./                                                                                           git:main*
[sudo] password for casual:
Sorry, try again.
[sudo] password for casual:
Sorry, try again.
[sudo] password for casual:
warning: Git tree '/mnt/HDD/General/Nextcloud/Documents/_Projects/2023/nixos' is dirty
building the system configuration...
warning: Git tree '/mnt/HDD/General/Nextcloud/Documents/_Projects/2023/nixos' is dirty
trace: warning: optionsDocBook is deprecated since 23.11 and will be removed in 24.05
trace: warning: optionsDocBook is deprecated since 23.11 and will be removed in 24.05
trace: warning: optionsDocBook is deprecated since 23.11 and will be removed in 24.05
trace: warning: casual profile: The option `programs.zsh.enableSyntaxHighlighting' defined in `/nix/store/4h149kgij8nfis6amaakj597bi8hmmw0-source/casual/zsh.nix' has been renamed to `programs.zsh.syntaxHighlighting.enable'.
error:
       … while calling the 'head' builtin

         at /nix/store/35dcag44a0ymww0vy0s4jjgxwpv9g62d-source/lib/attrsets.nix:850:11:

          849|         || pred here (elemAt values 1) (head values) then
          850|           head values
             |           ^
          851|         else

       … while evaluating the attribute 'value'

         at /nix/store/35dcag44a0ymww0vy0s4jjgxwpv9g62d-source/lib/modules.nix:807:9:

          806|     in warnDeprecation opt //
          807|       { value = builtins.addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          808|         inherit (res.defsFinal') highestPrio;

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: cannot look up '<nixos>' in pure evaluation mode (use '--impure' to override)

       at «none»:0: (source not available)
nixos ➤ sudo nixos-rebuild switch --flake ./                                                                                           git:main*
warning: Git tree '/mnt/HDD/General/Nextcloud/Documents/_Projects/2023/nixos' is dirty
building the system configuration...
warning: Git tree '/mnt/HDD/General/Nextcloud/Documents/_Projects/2023/nixos' is dirty
trace: warning: optionsDocBook is deprecated since 23.11 and will be removed in 24.05
trace: warning: optionsDocBook is deprecated since 23.11 and will be removed in 24.05
trace: warning: optionsDocBook is deprecated since 23.11 and will be removed in 24.05
trace: warning: casual profile: The option `programs.zsh.enableSyntaxHighlighting' defined in `/nix/store/icjpay5avp5vngxz71h329sndz1l648i-source/casual/zsh.nix' has been renamed to `programs.zsh.syntaxHighlighting.enable'.
error: builder for '/nix/store/nifakz9z26kwhh03fhki8kmnkhdab4a1-libretro-mednafen-snes-unstable-2023-09-24.drv' failed with exit code 2;
       last 10 log lines:
       >       | ^~~~~
       > ./mednafen/snes/src/lib/nall/string/base.hpp:38:15: error: 'size_t strlcat(char*, const char*, size_t)' redeclared inline without 'gnu_inline' attribute
       >    38 | inline size_t strlcat(char *dest, const char *src, size_t length);
       >       |               ^~~~~~~
       > /nix/store/x8lqlydsxbrwvf6p7v18gws8kn1xl37f-glibc-2.38-23-dev/include/bits/string_fortified.h:167:1: note: 'size_t strlcat(char*, const char*, size_t)' previously defined here
       >   167 | __NTH (strlcat (char *__restrict __dest, const char *__restrict __src,
       >       | ^~~~~
       > make: *** [Makefile:342: mednafen/snes/src/chip/dsp3/dsp3.o] Error 1
       > make: *** [Makefile:342: mednafen/snes/src/cartridge/cartridge.o] Error 1
       > make: *** [Makefile:342: mednafen/snes/src/chip/obc1/obc1.o] Error 1
       For full logs, run 'nix log /nix/store/nifakz9z26kwhh03fhki8kmnkhdab4a1-libretro-mednafen-snes-unstable-2023-09-24.drv'.
error: 1 dependencies of derivation '/nix/store/07wihn9zbir0vfxbh36bcllx2bd4z5p8-retroarch-with-cores-1.16.0.3.drv' failed to build
error: 1 dependencies of derivation '/nix/store/vprl0pk9qzhwjv4l9k7qb2jqsx9ldfgz-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/i9fz3r40cgpbcwi6mgc2s9zxpl60ypkd-nixos-system-Casual-PC-23.11.20231026.63678e9.drv' failed to build

➤ nix log /nix/store/nifakz9z26kwhh03fhki8kmnkhdab4a1-libretro-mednafen-snes-unstable-2023-09-24.drv
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/wqs93hsfz6sajja8h8ifkbss36phhk8c-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
building
build flags: -j12 SHELL=/nix/store/lf0wpjrj8yx4gsmw2s3xfl58ixmqk8qa-bash-5.2-p15/bin/bash platform=unix ARCH=x86_64
/nix/store/lf0wpjrj8yx4gsmw2s3xfl58ixmqk8qa-bash-5.2-p15/bin/bash: line 1: git: command not found
g++ -c -o mednafen/snes/interface.o mednafen/snes/interface.cpp -DWANT_32BPP -DWANT_STEREO_SOUND -DFRONTEND_SUPPORTS_RGB565 -O2 -DNDEBUG -fPIC  -I
. -I./mednafen/snes/src/lib -I./mednafen -I./mednafen/include -I./mednafen/intl -I./mednafen/hw_sound -I./mednafen/hw_cpu -I./mednafen/hw_misc -I.
/mednafen/snes/src/lib/libco  -DSIZEOF_DOUBLE=8 -Wall -Wno-sign-compare -Wno-unused-variable -Wno-unused-function -Wno-uninitialized -DMEDNAFEN_VE
RSION=\"0.9.31\" -DPACKAGE=\"mednafen\" -DMEDNAFEN_VERSION_NUMERIC=931 -DPSS_STYLE=1 -DMPC_FIXED_POINT -DWANT_SNES_EMU -DSTDC_HEADERS -D__STDC_LIM
IT_MACROS -D__LIBRETRO__ -D_LOW_ACCURACY_
g++ -c -o mednafen/snes/src/cartridge/cartridge.o mednafen/snes/src/cartridge/cartridge.cpp -DWANT_32BPP -DWANT_STEREO_SOUND -DFRONTEND_SUPPORTS_R
GB565 -O2 -DNDEBUG -fPIC  -I. -I./mednafen/snes/src/lib -I./mednafen -I./mednafen/include -I./mednafen/intl -I./mednafen/hw_sound -I./mednafen/hw_
cpu -I./mednafen/hw_misc -I./mednafen/snes/src/lib/libco  -DSIZEOF_DOUBLE=8 -Wall -Wno-sign-compare -Wno-unused-variable -Wno-unused-function -Wno
-uninitialized -DMEDNAFEN_VERSION=\"0.9.31\" -DPACKAGE=\"mednafen\" -DMEDNAFEN_VERSION_NUMERIC=931 -DPSS_STYLE=1 -DMPC_FIXED_POINT -DWANT_SNES_EMU
 -DSTDC_HEADERS -D__STDC_LIMIT_MACROS -D__LIBRETRO__ -D_LOW_ACCURACY_
g++ -c -o mednafen/snes/src/cheat/cheat.o mednafen/snes/src/cheat/cheat.cpp -DWANT_32BPP -DWANT_STEREO_SOUND -DFRONTEND_SUPPORTS_RGB565 -O2 -DNDEB
UG -fPIC  -I. -I./mednafen/snes/src/lib -I./mednafen -I./mednafen/include -I./mednafen/intl -I./mednafen/hw_sound -I./mednafen/hw_cpu -I./mednafen
/hw_misc -I./mednafen/snes/src/lib/libco  -DSIZEOF_DOUBLE=8 -Wall -Wno-sign-compare -Wno-unused-variable -Wno-unused-function -Wno-uninitialized -
DMEDNAFEN_VERSION=\"0.9.31\" -DPACKAGE=\"mednafen\" -DMEDNAFEN_VERSION_NUMERIC=931 -DPSS_STYLE=1 -DMPC_FIXED_POINT -DWANT_SNES_EMU -DSTDC_HEADERS
-D__STDC_LIMIT_MACROS -D__LIBRETRO__ -D_LOW_ACCURACY_
g++ -c -o mednafen/snes/src/chip/srtc/srtc.o mednafen/snes/src/chip/srtc/srtc.cpp -DWANT_32BPP -DWANT_STEREO_SOUND -DFRONTEND_SUPPORTS_RGB565 -O2
-DNDEBUG -fPIC  -I. -I./mednafen/snes/src/lib -I./mednafen -I./mednafen/include -I./mednafen/intl -I./mednafen/hw_sound -I./mednafen/hw_cpu -I./me
dnafen/hw_misc -I./mednafen/snes/src/lib/libco  -DSIZEOF_DOUBLE=8 -Wall -Wno-sign-compare -Wno-unused-variable -Wno-unused-function -Wno-uninitial
ized -DMEDNAFEN_VERSION=\"0.9.31\" -DPACKAGE=\"mednafen\" -DMEDNAFEN_VERSION_NUMERIC=931 -DPSS_STYLE=1 -DMPC_FIXED_POINT -DWANT_SNES_EMU -DSTDC_HE
ADERS -D__STDC_LIMIT_MACROS -D__LIBRETRO__ -D_LOW_ACCURACY_
g++ -c -o mednafen/snes/src/chip/21fx/21fx.o mednafen/snes/src/chip/21fx/21fx.cpp -DWANT_32BPP -DWANT_STEREO_SOUND -DFRONTEND_SUPPORTS_RGB565 -O2
-DNDEBUG -fPIC  -I. -I./mednafen/snes/src/lib -I./mednafen -I./mednafen/include -I./mednafen/intl -I./mednafen/hw_sound -I./mednafen/hw_cpu -I./me
dnafen/hw_misc -I./mednafen/snes/src/lib/libco  -DSIZEOF_DOUBLE=8 -Wall -Wno-sign-compare -Wno-unused-variable -Wno-unused-function -Wno-uninitial
ized -DMEDNAFEN_VERSION=\"0.9.31\" -DPACKAGE=\"mednafen\" -DMEDNAFEN_VERSION_NUMERIC=931 -DPSS_STYLE=1 -DMPC_FIXED_POINT -DWANT_SNES_EMU -DSTDC_HE
ADERS -D__STDC_LIMIT_MACROS -D__LIBRETRO__ -D_LOW_ACCURACY_
g++ -c -o mednafen/snes/src/chip/bsx/bsx.o mednafen/snes/src/chip/bsx/bsx.cpp -DWANT_32BPP -DWANT_STEREO_SOUND -DFRONTEND_SUPPORTS_RGB565 -O2 -DND
EBUG -fPIC  -I. -I./mednafen/snes/src/lib -I./mednafen -I./mednafen/include -I./mednafen/intl -I./mednafen/hw_sound -I./mednafen/hw_cpu -I./mednaf
en/hw_misc -I./mednafen/snes/src/lib/libco  -DSIZEOF_DOUBLE=8 -Wall -Wno-sign-compare -Wno-unused-variable -Wno-unused-function -Wno-uninitialized
 -DMEDNAFEN_VERSION=\"0.9.31\" -DPACKAGE=\"mednafen\" -DMEDNAFEN_VERSION_NUMERIC=931 -DPSS_STYLE=1 -DMPC_FIXED_POINT -DWANT_SNES_EMU -DSTDC_HEADER
S -D__STDC_LIMIT_MACROS -D__LIBRETRO__ -D_LOW_ACCURACY_
g++ -c -o mednafen/snes/src/chip/cx4/cx4.o mednafen/snes/src/chip/cx4/cx4.cpp -DWANT_32BPP -DWANT_STEREO_SOUND -DFRONTEND_SUPPORTS_RGB565 -O2 -DND
EBUG -fPIC  -I. -I./mednafen/snes/src/lib -I./mednafen -I./mednafen/include -I./mednafen/intl -I./mednafen/hw_sound -I./mednafen/hw_cpu -I./mednaf
en/hw_misc -I./mednafen/snes/src/lib/libco  -DSIZEOF_DOUBLE=8 -Wall -Wno-sign-compare -Wno-unused-variable -Wno-unused-function -Wno-uninitialized
 -DMEDNAFEN_VERSION=\"0.9.31\" -DPACKAGE=\"mednafen\" -DMEDNAFEN_VERSION_NUMERIC=931 -DPSS_STYLE=1 -DMPC_FIXED_POINT -DWANT_SNES_EMU -DSTDC_HEADER
S -D__STDC_LIMIT_MACROS -D__LIBRETRO__ -D_LOW_ACCURACY_
g++ -c -o mednafen/snes/src/chip/dsp1/dsp1.o mednafen/snes/src/chip/dsp1/dsp1.cpp -DWANT_32BPP -DWANT_STEREO_SOUND -DFRONTEND_SUPPORTS_RGB565 -O2
-DNDEBUG -fPIC  -I. -I./mednafen/snes/src/lib -I./mednafen -I./mednafen/include -I./mednafen/intl -I./mednafen/hw_sound -I./mednafen/hw_cpu -I./me
dnafen/hw_misc -I./mednafen/snes/src/lib/libco  -DSIZEOF_DOUBLE=8 -Wall -Wno-sign-compare -Wno-unused-variable -Wno-unused-function -Wno-uninitial
ized -DMEDNAFEN_VERSION=\"0.9.31\" -DPACKAGE=\"mednafen\" -DMEDNAFEN_VERSION_NUMERIC=931 -DPSS_STYLE=1 -DMPC_FIXED_POINT -DWANT_SNES_EMU -DSTDC_HE
ADERS -D__STDC_LIMIT_MACROS -D__LIBRETRO__ -D_LOW_ACCURACY_
g++ -c -o mednafen/snes/src/chip/dsp2/dsp2.o mednafen/snes/src/chip/dsp2/dsp2.cpp -DWANT_32BPP -DWANT_STEREO_SOUND -DFRONTEND_SUPPORTS_RGB565 -O2
-DNDEBUG -fPIC  -I. -I./mednafen/snes/src/lib -I./mednafen -I./mednafen/include -I./mednafen/intl -I./mednafen/hw_sound -I./mednafen/hw_cpu -I./me
dnafen/hw_misc -I./mednafen/snes/src/lib/libco  -DSIZEOF_DOUBLE=8 -Wall -Wno-sign-compare -Wno-unused-variable -Wno-unused-function -Wno-uninitial
ized -DMEDNAFEN_VERSION=\"0.9.31\" -DPACKAGE=\"mednafen\" -DMEDNAFEN_VERSION_NUMERIC=931 -DPSS_STYLE=1 -DMPC_FIXED_POINT -DWANT_SNES_EMU -DSTDC_HE
ADERS -D__STDC_LIMIT_MACROS -D__LIBRETRO__ -D_LOW_ACCURACY_
g++ -c -o mednafen/snes/src/chip/dsp3/dsp3.o mednafen/snes/src/chip/dsp3/dsp3.cpp -DWANT_32BPP -DWANT_STEREO_SOUND -DFRONTEND_SUPPORTS_RGB565 -O2
-DNDEBUG -fPIC  -I. -I./mednafen/snes/src/lib -I./mednafen -I./mednafen/include -I./mednafen/intl -I./mednafen/hw_sound -I./mednafen/hw_cpu -I./me
dnafen/hw_misc -I./mednafen/snes/src/lib/libco  -DSIZEOF_DOUBLE=8 -Wall -Wno-sign-compare -Wno-unused-variable -Wno-unused-function -Wno-uninitial
ized -DMEDNAFEN_VERSION=\"0.9.31\" -DPACKAGE=\"mednafen\" -DMEDNAFEN_VERSION_NUMERIC=931 -DPSS_STYLE=1 -DMPC_FIXED_POINT -DWANT_SNES_EMU -DSTDC_HE
ADERS -D__STDC_LIMIT_MACROS -D__LIBRETRO__ -D_LOW_ACCURACY_
g++ -c -o mednafen/snes/src/chip/dsp4/dsp4.o mednafen/snes/src/chip/dsp4/dsp4.cpp -DWANT_32BPP -DWANT_STEREO_SOUND -DFRONTEND_SUPPORTS_RGB565 -O2
-DNDEBUG -fPIC  -I. -I./mednafen/snes/src/lib -I./mednafen -I./mednafen/include -I./mednafen/intl -I./mednafen/hw_sound -I./mednafen/hw_cpu -I./me
dnafen/hw_misc -I./mednafen/snes/src/lib/libco  -DSIZEOF_DOUBLE=8 -Wall -Wno-sign-compare -Wno-unused-variable -Wno-unused-function -Wno-uninitial
ized -DMEDNAFEN_VERSION=\"0.9.31\" -DPACKAGE=\"mednafen\" -DMEDNAFEN_VERSION_NUMERIC=931 -DPSS_STYLE=1 -DMPC_FIXED_POINT -DWANT_SNES_EMU -DSTDC_HE
ADERS -D__STDC_LIMIT_MACROS -D__LIBRETRO__ -D_LOW_ACCURACY_
g++ -c -o mednafen/snes/src/chip/obc1/obc1.o mednafen/snes/src/chip/obc1/obc1.cpp -DWANT_32BPP -DWANT_STEREO_SOUND -DFRONTEND_SUPPORTS_RGB565 -O2
-DNDEBUG -fPIC  -I. -I./mednafen/snes/src/lib -I./mednafen -I./mednafen/include -I./mednafen/intl -I./mednafen/hw_sound -I./mednafen/hw_cpu -I./me
dnafen/hw_misc -I./mednafen/snes/src/lib/libco  -DSIZEOF_DOUBLE=8 -Wall -Wno-sign-compare -Wno-unused-variable -Wno-unused-function -Wno-uninitial
ized -DMEDNAFEN_VERSION=\"0.9.31\" -DPACKAGE=\"mednafen\" -DMEDNAFEN_VERSION_NUMERIC=931 -DPSS_STYLE=1 -DMPC_FIXED_POINT -DWANT_SNES_EMU -DSTDC_HE
ADERS -D__STDC_LIMIT_MACROS -D__LIBRETRO__ -D_LOW_ACCURACY_
In file included from ./mednafen/snes/src/lib/nall/string.hpp:4,
                 from ./mednafen/snes/src/lib/../base.hpp:32,
                 from mednafen/snes/src/chip/cx4/cx4.cpp:7:
./mednafen/snes/src/lib/nall/string/base.hpp:37:15: error: 'size_t strlcpy(char*, const char*, size_t)' redeclared inline without 'gnu_inline' att
ribute
   37 | inline size_t strlcpy(char *dest, const char *src, size_t length);
      |               ^~~~~~~
In file included from /nix/store/x8lqlydsxbrwvf6p7v18gws8kn1xl37f-glibc-2.38-23-dev/include/features.h:503,
                 from /nix/store/x8lqlydsxbrwvf6p7v18gws8kn1xl37f-glibc-2.38-23-dev/include/inttypes.h:25,
                 from ./mednafen/snes/src/lib/libco/retro_common_api.h:95,
                 from ./mednafen/snes/src/lib/libco/libco.h:26,
                 from ./mednafen/snes/src/lib/../base.hpp:15:
/nix/store/x8lqlydsxbrwvf6p7v18gws8kn1xl37f-glibc-2.38-23-dev/include/bits/string_fortified.h:150:1: note: 'size_t strlcpy(char*, const char*, siz
e_t)' previously defined here
  150 | __NTH (strlcpy (char *__restrict __dest, const char *__restrict __src,
      | ^~~~~
./mednafen/snes/src/lib/nall/string/base.hpp:38:15: error: 'size_t strlcat(char*, const char*, size_t)' redeclared inline without 'gnu_inline' att
ribute
   38 | inline size_t strlcat(char *dest, const char *src, size_t length);
      |               ^~~~~~~
/nix/store/x8lqlydsxbrwvf6p7v18gws8kn1xl37f-glibc-2.38-23-dev/include/bits/string_fortified.h:167:1: note: 'size_t strlcat(char*, const char*, siz
, size_t)' previously defined here
  167 | __NTH (strlcat (char *__restrict __dest, const char *__restrict __src,
      | ^~~~~
In file included from ./mednafen/snes/src/lib/nall/string.hpp:4,
                 from ./mednafen/snes/src/lib/../base.hpp:32,
                 from mednafen/snes/src/chip/21fx/21fx.cpp:1:
./mednafen/snes/src/lib/nall/string/base.hpp:37:15: error: 'size_t strlcpy(char*, const char*, size_t)' redeclared inline without 'gnu_inline' attribute
   37 | inline size_t strlcpy(char *dest, const char *src, size_t length);
      |               ^~~~~~~
In file included from /nix/store/x8lqlydsxbrwvf6p7v18gws8kn1xl37f-glibc-2.38-23-dev/include/features.h:503,
                 from /nix/store/x8lqlydsxbrwvf6p7v18gws8kn1xl37f-glibc-2.38-23-dev/include/inttypes.h:25,
                 from ./mednafen/snes/src/lib/libco/retro_common_api.h:95,
                 from ./mednafen/snes/src/lib/libco/libco.h:26,
                 from ./mednafen/snes/src/lib/../base.hpp:15:
/nix/store/x8lqlydsxbrwvf6p7v18gws8kn1xl37f-glibc-2.38-23-dev/include/bits/string_fortified.h:150:1: note: 'size_t strlcpy(char*, const char*, size_t)' previously defined here
  150 | __NTH (strlcpy (char *__restrict __dest, const char *__restrict __src,
      | ^~~~~
./mednafen/snes/src/lib/nall/string/base.hpp:38:15: error: 'size_t strlcat(char*, const char*, size_t)' redeclared inline without 'gnu_inline' attribute
   38 | inline size_t strlcat(char *dest, const char *src, size_t length);
      |               ^~~~~~~
/nix/store/x8lqlydsxbrwvf6p7v18gws8kn1xl37f-glibc-2.38-23-dev/include/bits/string_fortified.h:167:1: note: 'size_t strlcat(char*, const char*, size_t)' previously defined here
  167 | __NTH (strlcat (char *__restrict __dest, const char *__restrict __src,
      | ^~~~~
make: *** [Makefile:342: mednafen/snes/src/chip/cx4/cx4.o] Error 1
make: *** Waiting for unfinished jobs....
In file included from ./mednafen/snes/src/lib/nall/string.hpp:4,
                 from ./mednafen/snes/src/lib/../base.hpp:32,
                 from mednafen/snes/src/chip/dsp4/dsp4.cpp:1:
./mednafen/snes/src/lib/nall/string/base.hpp:37:15: error: 'size_t strlcpy(char*, const char*, size_t)' redeclared inline without 'gnu_inline' attribute
   37 | inline size_t strlcpy(char *dest, const char *src, size_t length);
      |               ^~~~~~~
In file included from /nix/store/x8lqlydsxbrwvf6p7v18gws8kn1xl37f-glibc-2.38-23-dev/include/features.h:503,
                 from /nix/store/x8lqlydsxbrwvf6p7v18gws8kn1xl37f-glibc-2.38-23-dev/include/inttypes.h:25,
                 from ./mednafen/snes/src/lib/libco/retro_common_api.h:95,
                 from ./mednafen/snes/src/lib/libco/libco.h:26,
                 from ./mednafen/snes/src/lib/../base.hpp:15:
/nix/store/x8lqlydsxbrwvf6p7v18gws8kn1xl37f-glibc-2.38-23-dev/include/bits/string_fortified.h:150:1: note: 'size_t strlcpy(char*, const char*, size_t)' previously defined here
  150 | __NTH (strlcpy (char *__restrict __dest, const char *__restrict __src,
      | ^~~~~
./mednafen/snes/src/lib/nall/string/base.hpp:38:15: error: 'size_t strlcat(char*, const char*, size_t)' redeclared inline without 'gnu_inline' attribute
   38 | inline size_t strlcat(char *dest, const char *src, size_t length);
      |               ^~~~~~~
/nix/store/x8lqlydsxbrwvf6p7v18gws8kn1xl37f-glibc-2.38-23-dev/include/bits/string_fortified.h:167:1: note: 'size_t strlcat(char*, const char*, size_t)' previously defined here
  167 | __NTH (strlcat (char *__restrict __dest, const char *__restrict __src,
      | ^~~~~
In file included from ./mednafen/snes/src/lib/nall/string.hpp:4,
                 from ./mednafen/snes/src/lib/../base.hpp:32,
                 from mednafen/snes/src/chip/dsp1/dsp1.cpp:1:
./mednafen/snes/src/lib/nall/string/base.hpp:37:15: error: 'size_t strlcpy(char*, const char*, size_t)' redeclared inline without 'gnu_inline' attribute
   37 | inline size_t strlcpy(char *dest, const char *src, size_t length);
      |               ^~~~~~~
In file included from /nix/store/x8lqlydsxbrwvf6p7v18gws8kn1xl37f-glibc-2.38-23-dev/include/features.h:503,
                 from /nix/store/x8lqlydsxbrwvf6p7v18gws8kn1xl37f-glibc-2.38-23-dev/include/inttypes.h:25,
                 from ./mednafen/snes/src/lib/libco/retro_common_api.h:95,
                 from ./mednafen/snes/src/lib/libco/libco.h:26,
                 from ./mednafen/snes/src/lib/../base.hpp:15:
/nix/store/x8lqlydsxbrwvf6p7v18gws8kn1xl37f-glibc-2.38-23-dev/include/bits/string_fortified.h:150:1: note: 'size_t strlcpy(char*, const char*, size_t)' previously defined here
  150 | __NTH (strlcpy (char *__restrict __dest, const char *__restrict __src,
      | ^~~~~
./mednafen/snes/src/lib/nall/string/base.hpp:38:15: error: 'size_t strlcat(char*, const char*, size_t)' redeclared inline without 'gnu_inline' attribute
   38 | inline size_t strlcat(char *dest, const char *src, size_t length);
      |               ^~~~~~~
/nix/store/x8lqlydsxbrwvf6p7v18gws8kn1xl37f-glibc-2.38-23-dev/include/bits/string_fortified.h:167:1: note: 'size_t strlcat(char*, const char*, size_t)' previously defined here
  167 | __NTH (strlcat (char *__restrict __dest, const char *__restrict __src,
      | ^~~~~
In file included from ./mednafen/snes/src/lib/nall/string.hpp:4,
                 from ./mednafen/snes/src/lib/../base.hpp:32,
                 from mednafen/snes/src/cheat/cheat.cpp:1:
./mednafen/snes/src/lib/nall/string/base.hpp:37:15: error: 'size_t strlcpy(char*, const char*, size_t)' redeclared inline without 'gnu_inline' attribute
   37 | inline size_t strlcpy(char *dest, const char *src, size_t length);
      |               ^~~~~~~
In file included from /nix/store/x8lqlydsxbrwvf6p7v18gws8kn1xl37f-glibc-2.38-23-dev/include/features.h:503,
                 from /nix/store/x8lqlydsxbrwvf6p7v18gws8kn1xl37f-glibc-2.38-23-dev/include/inttypes.h:25,
                 from ./mednafen/snes/src/lib/libco/retro_common_api.h:95,
                 from ./mednafen/snes/src/lib/libco/libco.h:26,
                 from ./mednafen/snes/src/lib/../base.hpp:15:
/nix/store/x8lqlydsxbrwvf6p7v18gws8kn1xl37f-glibc-2.38-23-dev/include/bits/string_fortified.h:150:1: note: 'size_t strlcpy(char*, const char*, size_t)' previously defined here
  150 | __NTH (strlcpy (char *__restrict __dest, const char *__restrict __src,
      | ^~~~~
./mednafen/snes/src/lib/nall/string/base.hpp:38:15: error: 'size_t strlcat(char*, const char*, size_t)' redeclared inline without 'gnu_inline' attribute
   38 | inline size_t strlcat(char *dest, const char *src, size_t length);
      |               ^~~~~~~
/nix/store/x8lqlydsxbrwvf6p7v18gws8kn1xl37f-glibc-2.38-23-dev/include/bits/string_fortified.h:167:1: note: 'size_t strlcat(char*, const char*, size_t)' previously defined here
  167 | __NTH (strlcat (char *__restrict __dest, const char *__restrict __src,
      | ^~~~~
In file included from ./mednafen/snes/src/lib/nall/string.hpp:4,
                 from ./mednafen/snes/src/lib/../base.hpp:32,
                 from mednafen/snes/src/chip/bsx/bsx.cpp:1:
./mednafen/snes/src/lib/nall/string/base.hpp:37:15: error: 'size_t strlcpy(char*, const char*, size_t)' redeclared inline without 'gnu_inline' attribute
   37 | inline size_t strlcpy(char *dest, const char *src, size_t length);
      |               ^~~~~~~
In file included from /nix/store/x8lqlydsxbrwvf6p7v18gws8kn1xl37f-glibc-2.38-23-dev/include/features.h:503,
                 from /nix/store/x8lqlydsxbrwvf6p7v18gws8kn1xl37f-glibc-2.38-23-dev/include/inttypes.h:25,
                 from ./mednafen/snes/src/lib/libco/retro_common_api.h:95,
                 from ./mednafen/snes/src/lib/libco/libco.h:26,
                 from ./mednafen/snes/src/lib/../base.hpp:15:
/nix/store/x8lqlydsxbrwvf6p7v18gws8kn1xl37f-glibc-2.38-23-dev/include/bits/string_fortified.h:150:1: note: 'size_t strlcpy(char*, const char*, size_t)' previously defined here
  150 | __NTH (strlcpy (char *__restrict __dest, const char *__restrict __src,
      | ^~~~~
./mednafen/snes/src/lib/nall/string/base.hpp:38:15: error: 'size_t strlcat(char*, const char*, size_t)' redeclared inline without 'gnu_inline' attribute
   38 | inline size_t strlcat(char *dest, const char *src, size_t length);
      |               ^~~~~~~
/nix/store/x8lqlydsxbrwvf6p7v18gws8kn1xl37f-glibc-2.38-23-dev/include/bits/string_fortified.h:167:1: note: 'size_t strlcat(char*, const char*, size_t)' previously defined here
  167 | __NTH (strlcat (char *__restrict __dest, const char *__restrict __src,
      | ^~~~~
make: *** [Makefile:342: mednafen/snes/src/chip/dsp4/dsp4.o] Error 1
make: *** [Makefile:342: mednafen/snes/src/chip/dsp1/dsp1.o] Error 1
In file included from ./mednafen/snes/src/lib/nall/string.hpp:4,
                 from ./mednafen/snes/src/lib/../base.hpp:32,
                 from mednafen/snes/src/chip/dsp2/dsp2.cpp:1:
./mednafen/snes/src/lib/nall/string/base.hpp:37:15: error: 'size_t strlcpy(char*, const char*, size_t)' redeclared inline without 'gnu_inline' attribute
   37 | inline size_t strlcpy(char *dest, const char *src, size_t length);
      |               ^~~~~~~
In file included from /nix/store/x8lqlydsxbrwvf6p7v18gws8kn1xl37f-glibc-2.38-23-dev/include/features.h:503,
                 from /nix/store/x8lqlydsxbrwvf6p7v18gws8kn1xl37f-glibc-2.38-23-dev/include/inttypes.h:25,
                 from ./mednafen/snes/src/lib/libco/retro_common_api.h:95,
                 from ./mednafen/snes/src/lib/libco/libco.h:26,
                 from ./mednafen/snes/src/lib/../base.hpp:15:
/nix/store/x8lqlydsxbrwvf6p7v18gws8kn1xl37f-glibc-2.38-23-dev/include/bits/string_fortified.h:150:1: note: 'size_t strlcpy(char*, const char*, size_t)' previously defined here
  150 | __NTH (strlcpy (char *__restrict __dest, const char *__restrict __src,
      | ^~~~~
./mednafen/snes/src/lib/nall/string/base.hpp:38:15: error: 'size_t strlcat(char*, const char*, size_t)' redeclared inline without 'gnu_inline' attribute
   38 | inline size_t strlcat(char *dest, const char *src, size_t length);
      |               ^~~~~~~
/nix/store/x8lqlydsxbrwvf6p7v18gws8kn1xl37f-glibc-2.38-23-dev/include/bits/string_fortified.h:167:1: note: 'size_t strlcat(char*, const char*, size_t)' previously defined here
  167 | __NTH (strlcat (char *__restrict __dest, const char *__restrict __src,
      | ^~~~~
In file included from ./mednafen/snes/src/lib/nall/string.hpp:4,
                 from ./mednafen/snes/src/lib/../base.hpp:32,
                 from mednafen/snes/src/chip/dsp3/dsp3.cpp:1:
./mednafen/snes/src/lib/nall/string/base.hpp:37:15: error: 'size_t strlcpy(char*, const char*, size_t)' redeclared inline without 'gnu_inline' attribute
   37 | inline size_t strlcpy(char *dest, const char *src, size_t length);
      |               ^~~~~~~
In file included from /nix/store/x8lqlydsxbrwvf6p7v18gws8kn1xl37f-glibc-2.38-23-dev/include/features.h:503,
                 from /nix/store/x8lqlydsxbrwvf6p7v18gws8kn1xl37f-glibc-2.38-23-dev/include/inttypes.h:25,
                 from ./mednafen/snes/src/lib/libco/retro_common_api.h:95,
                 from ./mednafen/snes/src/lib/libco/libco.h:26,
                 from ./mednafen/snes/src/lib/../base.hpp:15:
/nix/store/x8lqlydsxbrwvf6p7v18gws8kn1xl37f-glibc-2.38-23-dev/include/bits/string_fortified.h:150:1: note: 'size_t strlcpy(char*, const char*, size_t)' previously defined here
  150 | __NTH (strlcpy (char *__restrict __dest, const char *__restrict __src,
      | ^~~~~
./mednafen/snes/src/lib/nall/string/base.hpp:38:15: error: 'size_t strlcat(char*, const char*, size_t)' redeclared inline without 'gnu_inline' attribute
   38 | inline size_t strlcat(char *dest, const char *src, size_t length);
      |               ^~~~~~~
make: *** [Makefile:342: mednafen/snes/src/chip/21fx/21fx.o] Error 1
/nix/store/x8lqlydsxbrwvf6p7v18gws8kn1xl37f-glibc-2.38-23-dev/include/bits/string_fortified.h:167:1: note: 'size_t strlcat(char*, const char*, size_t)' previously defined here
  167 | __NTH (strlcat (char *__restrict __dest, const char *__restrict __src,
      | ^~~~~
make: *** [Makefile:342: mednafen/snes/src/chip/bsx/bsx.o] Error 1
In file included from ./mednafen/snes/src/lib/nall/string.hpp:4,
                 from mednafen/snes/src/base.hpp:32,
                 from mednafen/snes/interface.cpp:20:
./mednafen/snes/src/lib/nall/string/base.hpp:37:15: error: 'size_t strlcpy(char*, const char*, size_t)' redeclared inline without 'gnu_inline' attribute
   37 | inline size_t strlcpy(char *dest, const char *src, size_t length);
      |               ^~~~~~~
In file included from /nix/store/x8lqlydsxbrwvf6p7v18gws8kn1xl37f-glibc-2.38-23-dev/include/features.h:503,
                 from /nix/store/x8lqlydsxbrwvf6p7v18gws8kn1xl37f-glibc-2.38-23-dev/include/assert.h:35,
                 from mednafen/snes/../mednafen-types.h:4,
                 from mednafen/snes/../mednafen.h:4,
                 from mednafen/snes/interface.cpp:18:
/nix/store/x8lqlydsxbrwvf6p7v18gws8kn1xl37f-glibc-2.38-23-dev/include/bits/string_fortified.h:150:1: note: 'size_t strlcpy(char*, const char*, size_t)' previously defined here
  150 | __NTH (strlcpy (char *__restrict __dest, const char *__restrict __src,
      | ^~~~~
./mednafen/snes/src/lib/nall/string/base.hpp:38:15: error: 'size_t strlcat(char*, const char*, size_t)' redeclared inline without 'gnu_inline' attribute
   38 | inline size_t strlcat(char *dest, const char *src, size_t length);
      |               ^~~~~~~
/nix/store/x8lqlydsxbrwvf6p7v18gws8kn1xl37f-glibc-2.38-23-dev/include/bits/string_fortified.h:167:1: note: 'size_t strlcat(char*, const char*, size_t)' previously defined here
  167 | __NTH (strlcat (char *__restrict __dest, const char *__restrict __src,
      | ^~~~~
In file included from ./mednafen/snes/src/lib/nall/string.hpp:4,
                 from ./mednafen/snes/src/lib/../base.hpp:32,
                 from mednafen/snes/src/chip/srtc/srtc.cpp:1:
./mednafen/snes/src/lib/nall/string/base.hpp:37:15: error: 'size_t strlcpy(char*, const char*, size_t)' redeclared inline without 'gnu_inline' attribute
   37 | inline size_t strlcpy(char *dest, const char *src, size_t length);
      |               ^~~~~~~
In file included from /nix/store/x8lqlydsxbrwvf6p7v18gws8kn1xl37f-glibc-2.38-23-dev/include/features.h:503,
                 from /nix/store/x8lqlydsxbrwvf6p7v18gws8kn1xl37f-glibc-2.38-23-dev/include/inttypes.h:25,
                 from ./mednafen/snes/src/lib/libco/retro_common_api.h:95,
                 from ./mednafen/snes/src/lib/libco/libco.h:26,
                 from ./mednafen/snes/src/lib/../base.hpp:15:
/nix/store/x8lqlydsxbrwvf6p7v18gws8kn1xl37f-glibc-2.38-23-dev/include/bits/string_fortified.h:150:1: note: 'size_t strlcpy(char*, const char*, size_t)' previously defined here
  150 | __NTH (strlcpy (char *__restrict __dest, const char *__restrict __src,
      | ^~~~~
./mednafen/snes/src/lib/nall/string/base.hpp:38:15: error: 'size_t strlcat(char*, const char*, size_t)' redeclared inline without 'gnu_inline' attribute
   38 | inline size_t strlcat(char *dest, const char *src, size_t length);
      |               ^~~~~~~
/nix/store/x8lqlydsxbrwvf6p7v18gws8kn1xl37f-glibc-2.38-23-dev/include/bits/string_fortified.h:167:1: note: 'size_t strlcat(char*, const char*, size_t)' previously defined here
  167 | __NTH (strlcat (char *__restrict __dest, const char *__restrict __src,
      | ^~~~~
make: *** [Makefile:342: mednafen/snes/src/cheat/cheat.o] Error 1
mednafen/snes/interface.cpp: In function 'bool SaveMemorySub(bool, const char*, SNES::MappedRAM*, SNES::MappedRAM*)':
mednafen/snes/interface.cpp:354:9: warning: ignoring return value of 'size_t fread(void*, size_t, size_t, FILE*)' declared with attribute 'warn_unused_result' [-Wunused-result]
  354 |    fread(memoryA->data(), memoryA->size(), 1, gp);
      |    ~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
mednafen/snes/interface.cpp:360:9: warning: ignoring return value of 'size_t fread(void*, size_t, size_t, FILE*)' declared with attribute 'warn_unused_result' [-Wunused-result]
  360 |    fread(memoryB->data(), memoryB->size(), 1, gp);
      |    ~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
make: *** [Makefile:342: mednafen/snes/interface.o] Error 1
make: *** [Makefile:342: mednafen/snes/src/chip/srtc/srtc.o] Error 1
make: *** [Makefile:342: mednafen/snes/src/chip/dsp2/dsp2.o] Error 1
In file included from ./mednafen/snes/src/lib/nall/string.hpp:4,
                 from mednafen/snes/src/cartridge/../base.hpp:32,
                 from mednafen/snes/src/cartridge/cartridge.cpp:1:
./mednafen/snes/src/lib/nall/string/base.hpp:37:15: error: 'size_t strlcpy(char*, const char*, size_t)' redeclared inline without 'gnu_inline' attribute
   37 | inline size_t strlcpy(char *dest, const char *src, size_t length);
      |               ^~~~~~~
In file included from /nix/store/x8lqlydsxbrwvf6p7v18gws8kn1xl37f-glibc-2.38-23-dev/include/features.h:503,
                 from /nix/store/x8lqlydsxbrwvf6p7v18gws8kn1xl37f-glibc-2.38-23-dev/include/inttypes.h:25,
                 from ./mednafen/snes/src/lib/libco/retro_common_api.h:95,
                 from ./mednafen/snes/src/lib/libco/libco.h:26,
                 from mednafen/snes/src/cartridge/../base.hpp:15:
/nix/store/x8lqlydsxbrwvf6p7v18gws8kn1xl37f-glibc-2.38-23-dev/include/bits/string_fortified.h:150:1: note: 'size_t strlcpy(char*, const char*, size_t)' previously defined here
  150 | __NTH (strlcpy (char *__restrict __dest, const char *__restrict __src,
      | ^~~~~
./mednafen/snes/src/lib/nall/string/base.hpp:38:15: error: 'size_t strlcat(char*, const char*, size_t)' redeclared inline without 'gnu_inline' attribute
   38 | inline size_t strlcat(char *dest, const char *src, size_t length);
      |               ^~~~~~~
/nix/store/x8lqlydsxbrwvf6p7v18gws8kn1xl37f-glibc-2.38-23-dev/include/bits/string_fortified.h:167:1: note: 'size_t strlcat(char*, const char*, size_t)' previously defined here
  167 | __NTH (strlcat (char *__restrict __dest, const char *__restrict __src,
      | ^~~~~
In file included from ./mednafen/snes/src/lib/nall/string.hpp:4,
                 from ./mednafen/snes/src/lib/../base.hpp:32,
                 from mednafen/snes/src/chip/obc1/obc1.cpp:1:
./mednafen/snes/src/lib/nall/string/base.hpp:37:15: error: 'size_t strlcpy(char*, const char*, size_t)' redeclared inline without 'gnu_inline' attribute
   37 | inline size_t strlcpy(char *dest, const char *src, size_t length);
      |               ^~~~~~~
In file included from /nix/store/x8lqlydsxbrwvf6p7v18gws8kn1xl37f-glibc-2.38-23-dev/include/features.h:503,
                 from /nix/store/x8lqlydsxbrwvf6p7v18gws8kn1xl37f-glibc-2.38-23-dev/include/inttypes.h:25,
                 from ./mednafen/snes/src/lib/libco/retro_common_api.h:95,
                 from ./mednafen/snes/src/lib/libco/libco.h:26,
                 from ./mednafen/snes/src/lib/../base.hpp:15:
/nix/store/x8lqlydsxbrwvf6p7v18gws8kn1xl37f-glibc-2.38-23-dev/include/bits/string_fortified.h:150:1: note: 'size_t strlcpy(char*, const char*, size_t)' previously defined here
  150 | __NTH (strlcpy (char *__restrict __dest, const char *__restrict __src,
      | ^~~~~
./mednafen/snes/src/lib/nall/string/base.hpp:38:15: error: 'size_t strlcat(char*, const char*, size_t)' redeclared inline without 'gnu_inline' attribute
   38 | inline size_t strlcat(char *dest, const char *src, size_t length);
      |               ^~~~~~~
/nix/store/x8lqlydsxbrwvf6p7v18gws8kn1xl37f-glibc-2.38-23-dev/include/bits/string_fortified.h:167:1: note: 'size_t strlcat(char*, const char*, size_t)' previously defined here
  167 | __NTH (strlcat (char *__restrict __dest, const char *__restrict __src,
      | ^~~~~
make: *** [Makefile:342: mednafen/snes/src/chip/dsp3/dsp3.o] Error 1
make: *** [Makefile:342: mednafen/snes/src/cartridge/cartridge.o] Error 1
make: *** [Makefile:342: mednafen/snes/src/chip/obc1/obc1.o] Error 1
```
### Notify maintainers

@aanderse
@edwtjo
@MP2E
@thiagokokada
@hrdinka
### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.8-zen1, NixOS, 23.11 (Tapir), 23.11.20231026.63678e9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.1`
 - channels(root): `"nixos-23.05, nixpkgs"`
 - channels(casual): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/264733
