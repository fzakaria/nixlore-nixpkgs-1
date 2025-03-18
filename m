From: "usertam" <usertam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] freeimage: unstable-2021-11-01 -> 3.18.0-unstable-2024-04-18
Date: Tue, 18 Mar 2025 16:04:29 +0000
Message-ID: <369766.c2733823347@nixpkgs.nixlore.dev>
In-Reply-To: <369766@nixpkgs.nixlore.dev>
References: <369766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369766#issuecomment-2733823347
X-GitHub-Login: usertam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For `arrayfire` it is more of a `boost` problem:
```
arrayfire> In file included from include/boost/compute/detail/meta_kernel.hpp:39,
arrayfire>                  from include/boost/compute/iterator/buffer_iterator.hpp:26,
arrayfire>                  from include/boost/compute/algorithm/detail/copy_on_device.hpp:18,
arrayfire>                  from include/boost/compute/algorithm/copy.hpp:26,
arrayfire>                  from /build/source/src/backend/opencl/./kernel/sort_by_key_impl.hpp:25,
arrayfire>                  from /build/source/src/backend/opencl/kernel/sort_by_key/sort_by_key_impl.cpp:10:
arrayfire> include/boost/compute/detail/sha1.hpp: In member function 'boost::compute::detail::sha1::operator std::string()':
arrayfire> include/boost/compute/detail/sha1.hpp:41:26: error: cannot convert 'unsigned int [5]' to 'unsigned char (&)[20]'
```

For `deepin-camera` it is another third-party dep `libcam`:
```
deepin-camera> /build/source/libcam/libcam_encoder/mp4.c: In function 'mp4_write_packet':
deepin-camera> /build/source/libcam/libcam_encoder/mp4.c:122:13: error: implicit declaration of function 'set_video_time_capture' [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
deepin-camera>   122 |             set_video_time_capture((double)(pts)/1000/1000000);
deepin-camera>       |             ^~~~~~~~~~~~~~~~~~~~~~
```

For `sbclPackages.cl-freeimage` and `sbclPackages.clinch-freeimage` the build is trying to open `libpango.dylib`:
```
sbcl-cl-freeimage> BUILD FAILED: Unable to load foreign library (LIBFREEIMAGE).
sbcl-cl-freeimage>   Error opening shared object "libpango.dylib":
sbcl-cl-freeimage>   dlopen(libpango.dylib, 0x000A): tried: '/nix/store/pnmjz6qj1v3lq9f5sj914mz8jvlx21y8-freeimage-unstable-2024-04-18/lib/libpango.dylib' (no such file), '/usr/lib/libpango.dylib' (no such file, not in dyld cache), 'libpango.dylib' (no such file).
```

None of them are really related to `freeimage` itself, so I think it is better to open separate PRs for them.
