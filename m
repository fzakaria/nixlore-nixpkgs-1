From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hypseus-singe: init at 2.11.3
Date: Fri, 18 Apr 2025 17:21:49 +0000
Message-ID: <301821.c2815883321@nixpkgs.nixlore.dev>
In-Reply-To: <301821@nixpkgs.nixlore.dev>
References: <301821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301821#issuecomment-2815883321
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`hypseus-singe` is now getting build errors on latest unstable:
```
hypseus-singe> make: *** [Makefile:111: all] Error 2
error: builder for '/nix/store/l8my3j6nfngzyzqs3302mgb5j6kwdsbq-hypseus-singe-2.11.3.drv' failed with exit code 2;
       last 50 log lines:
       > [  8%] Building CXX object vldp/CMakeFiles/vldp.dir/vldp.cpp.o
       > [  9%] Building CXX object video/CMakeFiles/video.dir/tms9128nl.cpp.o
       > [  9%] Building CXX object ldp-in/CMakeFiles/ldp-in.dir/pr8210.cpp.o
       > [ 10%] Building CXX object video/CMakeFiles/video.dir/video.cpp.o
       > [ 11%] Building CXX object ldp-in/CMakeFiles/ldp-in.dir/vip9500sg.cpp.o
       > [ 12%] Building CXX object ldp-in/CMakeFiles/ldp-in.dir/ldv1000.cpp.o
       > [ 12%] Building C object video/CMakeFiles/video.dir/SDL_FontCache.c.o
       > [ 13%] Building CXX object ldp-in/CMakeFiles/ldp-in.dir/ldp1000.cpp.o
       > [ 13%] Building CXX object vldp/CMakeFiles/vldp.dir/vldp_internal.cpp.o
       > [ 14%] Building CXX object vldp/CMakeFiles/vldp.dir/mpegscan.cpp.o
       > [ 14%] Building CXX object ldp-in/CMakeFiles/ldp-in.dir/vp931.cpp.o
       > [ 15%] Building CXX object video/CMakeFiles/video.dir/led.cpp.o
       > [ 15%] Building CXX object video/CMakeFiles/video.dir/palette.cpp.o
       > [ 16%] Building CXX object video/CMakeFiles/video.dir/splash.cpp.o
       > [ 17%] Building CXX object ldp-in/CMakeFiles/ldp-in.dir/vp932.cpp.o
       > [ 18%] Building CXX object ldp-in/CMakeFiles/ldp-in.dir/pr7820.cpp.o
       > [ 19%] Building CXX object video/CMakeFiles/video.dir/rgb2yuv.cpp.o
       > [ 19%] Building CXX object ldp-in/CMakeFiles/ldp-in.dir/vp380.cpp.o
       > In file included from /build/source/src/video/video.cpp:37:
       > /nix/store/vjrb1ayf85l4b7xr21fi9kkdgxrk4fnc-sdl2-compat-2.32.52-dev/include/SDL2/SDL_syswm.h:68:10: fatal error: X11/Xlib.h: No such file or directory
       >    68 | #include <X11/Xlib.h>
       >       |          ^~~~~~~~~~~~
       > compilation terminated.
       > make[2]: *** [video/CMakeFiles/video.dir/build.make:79: video/CMakeFiles/video.dir/video.cpp.o] Error 1
       > make[2]: *** Waiting for unfinished jobs....
       > [ 19%] Linking CXX static library libtimer.a
       > [ 19%] Built target timer
       > [ 20%] Linking CXX static library libvldp.a
       > [ 20%] Built target vldp
       > [ 21%] Building CXX object sound/CMakeFiles/sound.dir/ssi263.cpp.o
       > [ 22%] Building CXX object sound/CMakeFiles/sound.dir/sn_intf.cpp.o
       > [ 22%] Building CXX object sound/CMakeFiles/sound.dir/tqsynth.cpp.o
       > [ 23%] Building CXX object sound/CMakeFiles/sound.dir/tms9919.cpp.o
       > [ 24%] Building CXX object sound/CMakeFiles/sound.dir/sound.cpp.o
       > [ 24%] Building CXX object sound/CMakeFiles/sound.dir/tms9919-sdl.cpp.o
       > [ 25%] Building CXX object sound/CMakeFiles/sound.dir/pc_beeper.cpp.o
       > [ 25%] Building CXX object sound/CMakeFiles/sound.dir/gisound.cpp.o
       > [ 26%] Building CXX object sound/CMakeFiles/sound.dir/dac.cpp.o
       > [ 27%] Building CXX object sound/CMakeFiles/sound.dir/samples.cpp.o
       > [ 27%] Building CXX object sound/CMakeFiles/sound.dir/tonegen.cpp.o
       > [ 28%] Building CXX object sound/CMakeFiles/sound.dir/mix.cpp.o
       > make[1]: *** [CMakeFiles/Makefile2:862: video/CMakeFiles/video.dir/all] Error 2
       > make[1]: *** Waiting for unfinished jobs....
       > [ 29%] Linking CXX static library libcpu_x86.a
       > [ 29%] Built target cpu_x86
       > [ 29%] Linking CXX static library libsound.a
       > [ 29%] Built target sound
       > [ 30%] Linking CXX static library libldp-in.a
       > [ 30%] Built target ldp-in
       > make: *** [Makefile:111: all] Error 2
```
