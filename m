From: "musjj" <musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: godot_4-mono
Date: Sun, 10 Nov 2024 21:27:36 +0000
Message-ID: <355073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355073
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. Build `godot_4-mono`

### Build log
```
    inlined from 'viaByteSinkToCharString' at thirdparty/icu4c/common/bytesinkutil.h:147:5,
    inlined from 'ulocimp_canonicalize_75_godot' at thirdparty/icu4c/common/uloc.cpp:2145:12:
thirdparty/icu4c/common/cmemory.cpp:99:13: warning: 'free' called on unallocated object 'result' [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wfree-nonheap-object-Wfree-nonheap-object8;;]
   99 |             uprv_default_free(buffer);
      |             ^
thirdparty/icu4c/common/bytesinkutil.h: In function 'ulocimp_canonicalize_75_godot':
thirdparty/icu4c/common/bytesinkutil.h:143:20: note: declared here
  143 |         CharString result;
      |                    ^
In function 'uprv_free_75_godot',
    inlined from 'releaseArray' at thirdparty/icu4c/common/cmemory.h:460:22,
    inlined from '__dt_base ' at thirdparty/icu4c/common/cmemory.h:363:38,
    inlined from '__dt_base ' at thirdparty/icu4c/common/charstr.h:56:20,
    inlined from 'getKeywordValue' at thirdparty/icu4c/common/unicode/locid.h:1267:1,
    inlined from '_copyExtensions' at thirdparty/icu4c/common/localebuilder.cpp:186:69,
    inlined from 'build' at thirdparty/icu4c/common/localebuilder.cpp:463:24:
thirdparty/icu4c/common/cmemory.cpp:99:13: warning: 'free' called on unallocated object 'result' [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wfree-nonheap-object-Wfree-nonheap-object8;;]
   99 |             uprv_default_free(buffer);
      |             ^
thirdparty/icu4c/common/unicode/locid.h: In member function 'build':
thirdparty/icu4c/common/unicode/locid.h:1263:17: note: declared here
 1263 |     StringClass result;
      |                 ^
thirdparty/freetype/src/autofit/afglobal.c: In function 'af_face_globals_new':
thirdparty/freetype/src/autofit/afglobal.c:344:5: warning: 'memset' writing 696 bytes into a region of size 0 overflows the destination [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wstringop-overflow=-Wstringop-overflow=8;;]
  344 |     FT_ZERO( &globals->metrics );
      |     ^
lto1: note: destination object is likely at address zero
servers/audio/effects/audio_effect_pitch_shift.cpp: In member function 'PitchShift.constprop':
servers/audio/effects/audio_effect_pitch_shift.cpp:163:31: warning: 'memset' specified bound between 18446744065119617024 and 18446744073709551608 exceeds maximum object size 9223372036854775807 [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wstringop-overflow=-Wstringop-overflow=8;;]
  163 |                         memset(gSynMagn, 0, fftFrameSize*sizeof(float));
      |                               ^
servers/audio/effects/audio_effect_pitch_shift.cpp:164:31: warning: 'memset' specified bound between 18446744065119617024 and 18446744073709551608 exceeds maximum object size 9223372036854775807 [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wstringop-overflow=-Wstringop-overflow=8;;]
  164 |                         memset(gSynFreq, 0, fftFrameSize*sizeof(float));
      |                               ^
lto1: fatal error: error writing to /tmp/ccNmqlp6.s: No space left on device
compilation terminated.
make: *** [/tmp/ccbN58pm.mk:338: /tmp/ccLYWg5c.ltrans112.ltrans.o] Error 1
make: *** Waiting for unfinished jobs....
lto1: fatal error: error writing to /tmp/ccBDcesr.s: No space left on device
compilation terminated.
make: *** [/tmp/ccbN58pm.mk:335: /tmp/ccLYWg5c.ltrans111.ltrans.o] Error 1
lto-wrapper: fatal error: make returned 2 exit status
compilation terminated.
/nix/store/pbixrqd120nnw8a0ygfpm3mnwlr1mbj7-binutils-2.43.1/bin/ld: error: lto-wrapper failed
collect2: error: ld returned 1 exit status
scons: *** [bin/godot.linuxbsd.editor.x86_64.mono] Error 1
scons: building terminated because of errors.
[Time elapsed: 00:48:45.12]
```
### Additional context

You can check the failing Hydra job here: https://hydra.nixos.org/build/278099603

### Notify maintainers

@shiryel @corngood

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.59, NixOS, 24.11 (Vicuna), 24.11.20241109.76612b1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - nixpkgs: `/nix/store/sh0v21n9zc03b94qjj4jkkg5mbsjkpzr-source`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/355073
