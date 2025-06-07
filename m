From: "k-soomro" <k-soomro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Revert "libfaketime: 0.9.10 -> 0.9.11"
Date: Sat, 07 Jun 2025 00:59:44 +0000
Message-ID: <414065.c2951348232@nixpkgs.nixlore.dev>
In-Reply-To: <414065@nixpkgs.nixlore.dev>
References: <414065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414065#issuecomment-2951348232
X-GitHub-Login: k-soomro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess this change hasn't been merged yet? I'm on `aarch64-darwin` and I'm getting the following error:

```bash
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/2hxlyhxzjcz02z9rmchjvazb4w549vxa-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/52r7rymmxcm5l534rlvsxgd2wfrgv7lm-nix-store-date.patch
patching file src/faketime.c
Hunk #1 succeeded at 50 with fuzz 2.
patching script interpreter paths in test src
test/test_OSX.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/8ivrpmp3arvxbr6imdwm2d28q9cjsqvi-bash-5.2p37/bin/sh"
test/randomtest.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/8ivrpmp3arvxbr6imdwm2d28q9cjsqvi-bash-5.2p37/bin/sh"
test/test_constructors.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/8ivrpmp3arvxbr6imdwm2d28q9cjsqvi-bash-5.2p37/bin/sh"
test/test_variable_data.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/8ivrpmp3arvxbr6imdwm2d28q9cjsqvi-bash-5.2p37/bin/bash"
test/test.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/8ivrpmp3arvxbr6imdwm2d28q9cjsqvi-bash-5.2p37/bin/sh"
test/testframe.sh: interpreter directive changed from "#! /bin/bash" to "/nix/store/8ivrpmp3arvxbr6imdwm2d28q9cjsqvi-bash-5.2p37/bin/bash"
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: SHELL=/nix/store/8ivrpmp3arvxbr6imdwm2d28q9cjsqvi-bash-5.2p37/bin/bash
make -f Makefile.OSX -C src all
make[1]: Entering directory '/private/tmp/nix-build-libfaketime-0.9.11.drv-0/source/src'
/nix/store/8ivrpmp3arvxbr6imdwm2d28q9cjsqvi-bash-5.2p37/bin/bash: line 1: sw_vers: command not found
clang -o libfaketime.1.dylib -DFAKE_SLEEP -DFAKE_INTERNAL_CALLS -DPREFIX='"'/nix/store/m1lfkzahx4d200r52zklmrgszvw04vbi-libfaketime-0.9.11'"'  -DMACOS_DYLD_INTERPOSE -DFAKE_SETTIME -target arm64e-apple-macos  -dynamiclib -current_version 0.9.11 -compatibility_version 0.7 -target arm64e-apple-macos -install_name /nix/store/m1lfkzahx4d200r52zklmrgszvw04vbi-libfaketime-0.9.11/lib/faketime/libfaketime.1.dylib libfaketime.c
Warning: supplying the --target arm64e-apple-macos != arm64-apple-darwin argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
[1mlibfaketime.c:211:72: [0m[0;1;35mwarning: [0m[1mdeclaration of 'struct stat64' will not be visible outside of this function [-Wvisibility][0m
  211 | [0;34mstatic[0m [0;34mint[0m          (*real_xstat64)         ([0;34mint[0m, [0;34mconst[0m [0;34mchar[0m *, [0;34mstruct[0m stat64 *);[0m
      | [0;1;32m                                                                       ^
[0m[1mlibfaketime.c:212:64: [0m[0;1;35mwarning: [0m[1mdeclaration of 'struct stat64' will not be visible outside of this function [-Wvisibility][0m
  212 | [0;34mstatic[0m [0;34mint[0m          (*real_fxstat64)        ([0;34mint[0m, [0;34mint[0m , [0;34mstruct[0m stat64 *);[0m
      | [0;1;32m                                                               ^
[0m[1mlibfaketime.c:213:78: [0m[0;1;35mwarning: [0m[1mdeclaration of 'struct stat64' will not be visible outside of this function [-Wvisibility][0m
  213 | [0;34mstatic[0m [0;34mint[0m          (*real_fxstatat64)      ([0;34mint[0m, [0;34mint[0m , [0;34mconst[0m [0;34mchar[0m *, [0;34mstruct[0m stat64 *, [0;34mint[0m);[0m
      | [0;1;32m                                                                             ^
[0m[1mlibfaketime.c:214:72: [0m[0;1;35mwarning: [0m[1mdeclaration of 'struct stat64' will not be visible outside of this function [-Wvisibility][0m
  214 | [0;34mstatic[0m [0;34mint[0m          (*real_lxstat64)        ([0;34mint[0m, [0;34mconst[0m [0;34mchar[0m *, [0;34mstruct[0m stat64 *);[0m
      | [0;1;32m                                                                       ^
[0m4 warnings generated.
ld: warning: ignoring file /nix/store/cvhbqa01i5yy7xmmpqp1hbnvq7kpvgsx-clang-wrapper-19.1.7/resource-root/lib/darwin/libclang_rt.osx.a, building for macOS-arm64e but attempting to link with file built for Mac Catalyst-arm64
ld: warning: object file built with an incompatible arm64e ABI: '/private/tmp/nix-build-libfaketime-0.9.11.drv-0/libfaketime-824298.o'
clang -o faketime -DFAKE_SLEEP -DFAKE_INTERNAL_CALLS -DPREFIX='"'/nix/store/m1lfkzahx4d200r52zklmrgszvw04vbi-libfaketime-0.9.11'"'  -DMACOS_DYLD_INTERPOSE -DFAKE_SETTIME -target arm64e-apple-macos  faketime.c
Warning: supplying the --target arm64e-apple-macos != arm64-apple-darwin argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
ld: warning: ignoring file /nix/store/cvhbqa01i5yy7xmmpqp1hbnvq7kpvgsx-clang-wrapper-19.1.7/resource-root/lib/darwin/libclang_rt.osx.a, building for macOS-arm64e but attempting to link with file built for Mac Catalyst-arm64
ld: warning: object file built with an incompatible arm64e ABI: '/private/tmp/nix-build-libfaketime-0.9.11.drv-0/faketime-8e46b9.o'
make[1]: Leaving directory '/private/tmp/nix-build-libfaketime-0.9.11.drv-0/source/src'
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
check flags: SHELL=/nix/store/8ivrpmp3arvxbr6imdwm2d28q9cjsqvi-bash-5.2p37/bin/bash VERBOSE=y test
make -f Makefile.OSX -C src all
make[1]: Entering directory '/private/tmp/nix-build-libfaketime-0.9.11.drv-0/source/src'
/nix/store/8ivrpmp3arvxbr6imdwm2d28q9cjsqvi-bash-5.2p37/bin/bash: line 1: sw_vers: command not found
make[1]: Nothing to be done for 'all'.
make[1]: Leaving directory '/private/tmp/nix-build-libfaketime-0.9.11.drv-0/source/src'
make -f Makefile.OSX -C test all
make[1]: Entering directory '/private/tmp/nix-build-libfaketime-0.9.11.drv-0/source/test'
clang -c -std=gnu99 -Wall -DFAKE_STAT  timetest.c
clang -o timetest timetest.o 
./testframe.sh functests
# Begin Test Suites in functests

# Begin functests/test_exclude_mono.sh
# PLATFORM=mac
out= When not faking monotonic time, timestamps should be different ref= - bad
# functests/test_exclude_mono.sh summary: 0 succeeded, 1 failed
testframe.sh: error: functests/test_exclude_mono.sh run exit_status=1!
# End functests/test_exclude_mono.sh - BAD

# Begin functests/test_null.sh
out=0 () ref=1749257260 - ok
# functests/test_null.sh summary: 1 succeeded, 0 failed
# End functests/test_null.sh - OK

# Begin functests/test_true.sh
# functests/test_true.sh summary: 1 succeeded, 0 failed
# End functests/test_true.sh - OK

# Begin functests/test_walkone.sh
# PLATFORM=mac
out=1 (skipping test, install gdate) - ok
out=2 (skipping test, install gdate) - ok
out=4 (skipping test, install gdate) - ok
out=8 (skipping test, install gdate) - ok
out=16 (skipping test, install gdate) - ok
out=32 (skipping test, install gdate) - ok
out=64 (skipping test, install gdate) - ok
out=128 (skipping test, install gdate) - ok
out=256 (skipping test, install gdate) - ok
out=512 (skipping test, install gdate) - ok
out=1024 (skipping test, install gdate) - ok
out=2048 (skipping test, install gdate) - ok
out=4096 (skipping test, install gdate) - ok
out=8192 (skipping test, install gdate) - ok
out=16384 (skipping test, install gdate) - ok
out=32768 (skipping test, install gdate) - ok
out=65536 (skipping test, install gdate) - ok
out=131072 (skipping test, install gdate) - ok
out=262144 (skipping test, install gdate) - ok
out=524288 (skipping test, install gdate) - ok
out=1048576 (skipping test, install gdate) - ok
out=2097152 (skipping test, install gdate) - ok
out=4194304 (skipping test, install gdate) - ok
out=8388608 (skipping test, install gdate) - ok
out=16777216 (skipping test, install gdate) - ok
out=33554432 (skipping test, install gdate) - ok
out=67108864 (skipping test, install gdate) - ok
out=134217728 (skipping test, install gdate) - ok
out=268435456 (skipping test, install gdate) - ok
out=536870912 (skipping test, install gdate) - ok
out=1073741824 (skipping test, install gdate) - ok
# functests/test_walkone.sh summary: 31 succeeded, 0 failed
# End functests/test_walkone.sh - OK

# Test Suites summary: 3 succeeded, 1 failed
# End Test Suites - BAD
make[1]: *** [Makefile.OSX:22: functest] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-libfaketime-0.9.11.drv-0/source/test'
make: *** [Makefile:12: test] Error 2
```
