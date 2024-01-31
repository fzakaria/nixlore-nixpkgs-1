From: "joegilkes" <joegilkes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alsa-lib: 1.2.9 -> 1.2.11
Date: Wed, 31 Jan 2024 20:18:05 +0000
Message-ID: <276663.c1919880347@nixpkgs.nixlore.dev>
In-Reply-To: <276663@nixpkgs.nixlore.dev>
References: <276663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276663#issuecomment-1919880347
X-GitHub-Login: joegilkes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unsure why but this isn't working for me. Adding this `alsa-lib` derivation as an overlay to my system's flake (otherwise running on Unstable) and rebuilding causes `alsa-lib` to compile fine, but dependencies down the line seem to break:

```
error: builder for '/nix/store/898lffycchjr7s4yb6lzvkcxrs6xxpc7-wildmidi-0.4.5.drv' failed with exit code 2;
       last 50 log lines:
       > -- Performing Test OSS_FOUND
       > -- Performing Test OSS_FOUND - Success
       > -- Found OSS.
       > -- M_LIBRARY: /nix/store/qcssalnxr02k3fyr3n6lvrb4p842k8n2-glibc-2.38-27/lib/libm.so
       > -- Configuring done (2.6s)
       > -- Generating done (0.0s)
       > CMake Warning:
       >   Manually-specified variables were not used by the project:
       >
       >     BUILD_TESTING
       >     CMAKE_CXX_COMPILER
       >     CMAKE_EXPORT_NO_PACKAGE_REGISTRY
       >     CMAKE_POLICY_DEFAULT_CMP0025
       >
       > 
       > -- Build files have been written to: /build/source/build
       > cmake: enabled parallel building
       > cmake: enabled parallel installing
       > Running phase: buildPhase
       > build flags: -j12 SHELL=/nix/store/bdzvgpz8y5qd4iy4p59zl74l2qk5gcgy-bash-5.2-p21/bin/bash
       > [ 10%] Building C object src/CMakeFiles/libwildmidi.dir/file_io.c.o
       > [ 10%] Building C object src/CMakeFiles/libwildmidi.dir/wm_error.c.o
       > [ 15%] Building C object src/CMakeFiles/libwildmidi.dir/wildmidi_lib.c.o
       > [ 20%] Building C object src/CMakeFiles/libwildmidi.dir/lock.c.o
       > [ 25%] Building C object src/CMakeFiles/libwildmidi.dir/reverb.c.o
       > [ 30%] Building C object src/CMakeFiles/libwildmidi.dir/gus_pat.c.o
       > [ 35%] Building C object src/CMakeFiles/libwildmidi.dir/internal_midi.c.o
       > [ 40%] Building C object src/CMakeFiles/libwildmidi.dir/f_midi.c.o
       > [ 45%] Building C object src/CMakeFiles/libwildmidi.dir/patches.c.o
       > [ 50%] Building C object src/CMakeFiles/libwildmidi.dir/f_xmidi.c.o
       > [ 55%] Building C object src/CMakeFiles/libwildmidi.dir/f_hmp.c.o
       > [ 60%] Building C object src/CMakeFiles/libwildmidi.dir/f_mus.c.o
       > [ 65%] Building C object src/CMakeFiles/libwildmidi.dir/f_hmi.c.o
       > [ 70%] Building C object src/CMakeFiles/libwildmidi.dir/sample.c.o
       > [ 75%] Building C object src/CMakeFiles/libwildmidi.dir/mus2mid.c.o
       > [ 80%] Building C object src/CMakeFiles/libwildmidi.dir/xmi2mid.c.o
       > [ 85%] Linking C shared library ../libWildMidi.so
       > [ 85%] Built target libwildmidi
       > [ 95%] Building C object src/CMakeFiles/wildmidi.dir/wildmidi.c.o
       > [ 95%] Building C object src/CMakeFiles/wildmidi.dir/wm_tty.c.o
       > [100%] Linking C executable ../wildmidi
       > /nix/store/wy426y8v9i81kvbrrcc2yiwc7dxihagg-binutils-2.40/bin/ld: skipping incompatible /nix/store/qlbkdgwklmh3xz0r36z5a5lrzc80vzgn-alsa-lib-1.2.10/lib/libasound.so when searching for -lasound
       > /nix/store/wy426y8v9i81kvbrrcc2yiwc7dxihagg-binutils-2.40/bin/ld: skipping incompatible /nix/store/qlbkdgwklmh3xz0r36z5a5lrzc80vzgn-alsa-lib-1.2.10/lib/libasound.so when searching for -lasound
       > /nix/store/wy426y8v9i81kvbrrcc2yiwc7dxihagg-binutils-2.40/bin/ld: cannot find -lasound: No such file or directory
       > /nix/store/wy426y8v9i81kvbrrcc2yiwc7dxihagg-binutils-2.40/bin/ld: skipping incompatible /nix/store/qlbkdgwklmh3xz0r36z5a5lrzc80vzgn-alsa-lib-1.2.10/lib/libasound.so when searching for -lasound
       > /nix/store/wy426y8v9i81kvbrrcc2yiwc7dxihagg-binutils-2.40/bin/ld: skipping incompatible /nix/store/qlbkdgwklmh3xz0r36z5a5lrzc80vzgn-alsa-lib-1.2.10/lib/libasound.so when searching for -lasound
       > collect2: error: ld returned 1 exit status
       > make[2]: *** [src/CMakeFiles/wildmidi.dir/build.make:116: wildmidi] Error 1
       > make[1]: *** [CMakeFiles/Makefile2:153: src/CMakeFiles/wildmidi.dir/all] Error 2
       > make: *** [Makefile:136: all] Error 2
```

`wildmidi` is a dependency of `bottles`, so everything from there on fails to compile. I don't know why `libasound.so` is registering as incompatible, but it's coming directly from `alsa-lib`.
