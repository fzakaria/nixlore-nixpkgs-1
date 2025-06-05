From: "mksafavi" <mksafavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.hiprt: init at 2.5.a21e075.3
Date: Thu, 05 Jun 2025 18:12:24 +0000
Message-ID: <411736.c2945557553@nixpkgs.nixlore.dev>
In-Reply-To: <411736@nixpkgs.nixlore.dev>
References: <411736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411736#issuecomment-2945557553
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Still working to see what the deal is with the sizes of those hipfb and bc files, how big are they for you?

Thanks for pointing out the file names. The cmake install didn't copy the bc file. It was next to some python scripts. copying it to the build output fixed the runtime issues that I had.

File sizes are around 1.1MBs with `BITCODE=ON`.
I also tried `BAKE_COMPILED_KERNEL=ON`. With that the `.so` file was around 1.5MBs but I couldn't get the examples to run.
```
./lib:
total 2800
-r--r--r-- 12 root root  609895 Jan  1  1970 hiprt02005_6.3_amd.hipfb
-r--r--r--  2 root root 1111019 Jan  1  1970 hiprt02005_6.3_amd_lib_linux.bc
-r-xr-xr-x 10 root root 1050176 Jan  1  1970 libhiprt0200564.so*
-r--r--r-- 12 root root   89922 Jan  1  1970 oro_compiled_kernels.hipfb
```
> if you add the /lib subdirectory of the rocmPackages.clr derivation to LD_LIBRARY_PATH, the examples seem to work.

Adding clr/lib to library path solved that issue. 👍
```
hiprt ver.02005
Executing on 'AMD Radeon RX 6800 XT'
In file included from /tmp/nix-shell-47955-0/comgr-67b6cf/input/../common/TutorialKernels.h:23:
../common/Aabb.h:24:10: fatal error: 'hiprt/hiprt_types.h' file not found
   24 | #include <hiprt/hiprt_types.h>
      |          ^~~~~~~~~~~~~~~~~~~~~
1 error generated when compiling for gfx1030.
```
After adding the hiprt  include directory:
```
hiprt ver.02005
Executing on 'AMD Radeon RX 6800 XT'
orortcLinkAddFile FAILED (error=2) loading file: /nix/store/xjn8gydp3nm8pg57lp9435xdgbd0i8q9-hiprt-2.5.a21e075.3/lib/hiprt02005_6.3_amd_lib_linux.bc
Orortc error: 'HIPRTC_ERROR_PROGRAM_CREATION_FAILURE' [ 2 ] on line 407 in '/build/source/hiprt/impl/Compiler.cpp'.HIPRT error: '2' on line 224  in '../common/TutorialBase.cpp'.
```
Now I just realized that bc file isn't there. 😅  `/nix/store/xjn8gydp3nm8pg57lp9435xdgbd0i8q9-hiprt-2.5.a21e075.3/lib/hiprt02005_6.3_amd_lib_linux.bc`

I ran the first 5 examples and the images are the same as the demo one, so I think it's working now.
