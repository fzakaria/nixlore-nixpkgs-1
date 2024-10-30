From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stardust-xr-server: init at 0.44.1
Date: Wed, 30 Oct 2024 20:53:22 +0000
Message-ID: <324375.r2406288973@nixpkgs.nixlore.dev>
In-Reply-To: <324375@nixpkgs.nixlore.dev>
References: <324375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324375#pullrequestreview-2406288973
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Build fails
```
  CMake Warning at build/cpm/CPM_0.32.2.cmake:76 (message):
    CPM: Your project is using an unstable development version of CPM.cmake.
    Please update to a recent release if possible.  See
    https://github.com/cpm-cmake/CPM.cmake for details.
  Call Stack (most recent call first):
    cmake/CPM.cmake:21 (include)
    CMakeLists.txt:111 (include)


  CMake Warning:
    Manually-specified variables were not used by the project:

      CMAKE_ASM_COMPILER
      CMAKE_ASM_FLAGS


  In file included from /build/cargo-vendor-dir/stereokit-sys-2.5.6/StereoKit/StereoKitC/libraries/sk_gpu.cpp:2:
  /build/cargo-vendor-dir/stereokit-sys-2.5.6/StereoKit/StereoKitC/libraries/sk_gpu.h: In function 'bool skg_read_file(const char*, void**, size_t*)':
  /build/cargo-vendor-dir/stereokit-sys-2.5.6/StereoKit/StereoKitC/libraries/sk_gpu.h:4817:15: warning: ignoring return value of 'size_t fread(void*, size_t, size_t, FILE*)' declared with attribute 'warn_unused_result' [-Wunused-result]
   4817 |         fread (*out_data, *out_size, 1, fp);
        |         ~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
  /build/cargo-vendor-dir/stereokit-sys-2.5.6/StereoKit/StereoKitC/platforms/linux.cpp:10:10: fatal error: X11/extensions/Xfixes.h: No such file or directory
     10 | #include <X11/extensions/Xfixes.h>
        |          ^~~~~~~~~~~~~~~~~~~~~~~~~
  compilation terminated.
  make[2]: *** [CMakeFiles/StereoKitC.dir/build.make:860: CMakeFiles/StereoKitC.dir/StereoKitC/platforms/linux.cpp.o] Error 1
  make[2]: *** Waiting for unfinished jobs....
  make[1]: *** [CMakeFiles/Makefile2:83: CMakeFiles/StereoKitC.dir/all] Error 2
  make: *** [Makefile:136: all] Error 2
  thread 'main' panicked at /build/cargo-vendor-dir/cmake-0.1.50/src/lib.rs:1098:5:

  command did not execute successfully, got: exit status: 2

  build script failed, must exit now
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
```
