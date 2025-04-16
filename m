From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zluda: fails to build
Date: Wed, 16 Apr 2025 17:45:44 +0000
Message-ID: <390469.c2810280199@nixpkgs.nixlore.dev>
In-Reply-To: <390469@nixpkgs.nixlore.dev>
References: <390469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/390469#issuecomment-2810280199
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have another issue on master:
```
error: builder for '/nix/store/xgrg5navl2lcs6mjkpym2539svafx859-zluda-4-unstable-2025-01-28.drv' failed with exit code 101;
       last 25 log lines:
       >
       >
       >     No build type selected.  You need to pass -DCMAKE_BUILD_TYPE=<type> in
       >     order to configure LLVM.
       >
       >     Available options are:
       >
       >       * -DCMAKE_BUILD_TYPE=Release - For an optimized build with no assertions or debug info.
       >       * -DCMAKE_BUILD_TYPE=Debug - For an unoptimized build with assertions and debug info.
       >       * -DCMAKE_BUILD_TYPE=RelWithDebInfo - For an optimized build with no assertions but with debug info.
       >       * -DCMAKE_BUILD_TYPE=MinSizeRel - For a build optimized for size instead of speed.
       >
       >     Learn more about these options in our documentation at
       >     https://llvm.org/docs/CMake.html#cmake-build-type
       >
       >
       >
       >
       >   thread 'main' panicked at /build/zluda-4-unstable-2025-01-28-vendor/cmake-0.1.51/src/lib.rs:1100:5:
       >
       >   command did not execute successfully, got: exit status: 1
       >
       >   build script failed, must exit now
       >   note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
       > warning: build failed, waiting for other jobs to finish...
       For full logs, run 'nix log /nix/store/xgrg5navl2lcs6mjkpym2539svafx859-zluda-4-unstable-2025-01-28.drv'.
```
Should be something minor, it works fine on `github:LunNova/nixpkgs/rocm-update`
