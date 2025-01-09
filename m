From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] duckstation: 0.1-6759 -> 0.1-7465, build with clang
Date: Thu, 09 Jan 2025 16:25:58 +0000
Message-ID: <365429.c2580730714@nixpkgs.nixlore.dev>
In-Reply-To: <365429@nixpkgs.nixlore.dev>
References: <365429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365429#issuecomment-2580730714
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Broke aarch64-linux, [as was indicated by ofborg](https://logs.ofborg.org/?key=nixos/nixpkgs.365429&attempt_id=64c2ff96-5bc4-4b7e-bf74-2b945baf5e2d):

```
[60/355] Building CXX object src/common/CMakeFiles/common.dir/gsvector.cpp.o
FAILED: src/common/CMakeFiles/common.dir/gsvector.cpp.o 
/nix/store/axikx8yj4ha02kdq7zk3cyvzy9jxcl3d-clang-wrapper-19.1.5/bin/clang++ -DOVERRIDE_HOST_CACHE_LINE_SIZE=64 -DOVERRIDE_HOST_PAGE_SIZE=4096 -I/build/source/src/common/.. -I/build/source/dep/fmt/include -I/build/source/dep/fast_float/include -Wall -Wno-invalid-offsetof -Wno-switch -fno-exceptions -fno-rtti -DFMT_EXCEPTIONS=0 -O3 -DNDEBUG -std=gnu++20 -fPIC -MD -MT src/common/CMakeFiles/common.dir/gsvector.cpp.o -MF src/common/CMakeFiles/common.dir/gsvector.cpp.o.d -o src/common/CMakeFiles/common.dir/gsvector.cpp.o -c /build/source/src/common/gsvector.cpp
In file included from /build/source/src/common/gsvector.cpp:4:
In file included from /build/source/src/common/gsvector.h:15:
/build/source/src/common/../common/gsvector_neon.h:870:41: error: no matching function for call to 'vreinterpret_u32_s32'
  870 |     const uint32x2_t masks = vshr_n_u32(vreinterpret_u32_s32(v2s), 31);
      |                                         ^~~~~~~~~~~~~~~~~~~~
/nix/store/axikx8yj4ha02kdq7zk3cyvzy9jxcl3d-clang-wrapper-19.1.5/resource-root/include/arm_neon.h:28381:21: note: expanded from macro 'vshr_n_u32'
 28381 |   uint32x2_t __s0 = __p0; \
       |                     ^~~~
/nix/store/axikx8yj4ha02kdq7zk3cyvzy9jxcl3d-clang-wrapper-19.1.5/resource-root/include/arm_neon.h:59076:49: note: candidate function not viable: no known conversion from 'const float32x2_t' (vector of 2 'float32_t' values) to 'int32x2_t' (vector of 2 'int32_t' values) for 1st argument
 59076 | __ai __attribute__((target("neon"))) uint32x2_t vreinterpret_u32_s32(int32x2_t __p0) {
       |                                                 ^                    ~~~~~~~~~~~~~~
In file included from /build/source/src/common/gsvector.cpp:4:
In file included from /build/source/src/common/gsvector.h:15:
/build/source/src/common/../common/gsvector_neon.h:2885:22: error: no matching function for call to 'vreinterpretq_f32_f64'
 2885 |     return GSVector4(vreinterpretq_f32_f64(vcgtq_f64(vreinterpretq_f64_f32(v4s), vreinterpretq_f64_f32(v.v4s))));
      |                      ^~~~~~~~~~~~~~~~~~~~~
/nix/store/axikx8yj4ha02kdq7zk3cyvzy9jxcl3d-clang-wrapper-19.1.5/resource-root/include/arm_neon.h:58656:50: note: candidate function not viable: no known conversion from 'uint64x2_t' (vector of 2 'uint64_t' values) to 'float64x2_t' (vector of 2 'float64_t' values) for 1st argument
 58656 | __ai __attribute__((target("neon"))) float32x4_t vreinterpretq_f32_f64(float64x2_t __p0) {
       |                                                  ^                     ~~~~~~~~~~~~~~~~
In file included from /build/source/src/common/gsvector.cpp:4:
In file included from /build/source/src/common/gsvector.h:15:
/build/source/src/common/../common/gsvector_neon.h:2897:22: error: no matching function for call to 'vreinterpretq_f32_f64'
 2897 |     return GSVector4(vreinterpretq_f32_f64(vceqq_f64(vreinterpretq_f64_f32(v4s), vreinterpretq_f64_f32(v.v4s))));
      |                      ^~~~~~~~~~~~~~~~~~~~~
/nix/store/axikx8yj4ha02kdq7zk3cyvzy9jxcl3d-clang-wrapper-19.1.5/resource-root/include/arm_neon.h:58656:50: note: candidate function not viable: no known conversion from 'uint64x2_t' (vector of 2 'uint64_t' values) to 'float64x2_t' (vector of 2 'float64_t' values) for 1st argument
 58656 | __ai __attribute__((target("neon"))) float32x4_t vreinterpretq_f32_f64(float64x2_t __p0) {
       |                                                  ^                     ~~~~~~~~~~~~~~~~
In file included from /build/source/src/common/gsvector.cpp:4:
In file included from /build/source/src/common/gsvector.h:15:
/build/source/src/common/../common/gsvector_neon.h:2909:22: error: no matching function for call to 'vreinterpretq_f32_f64'
 2909 |     return GSVector4(vreinterpretq_f32_f64(vcgtq_f64(vreinterpretq_f64_f32(v4s), vreinterpretq_f64_f32(v.v4s))));
      |                      ^~~~~~~~~~~~~~~~~~~~~
/nix/store/axikx8yj4ha02kdq7zk3cyvzy9jxcl3d-clang-wrapper-19.1.5/resource-root/include/arm_neon.h:58656:50: note: candidate function not viable: no known conversion from 'uint64x2_t' (vector of 2 'uint64_t' values) to 'float64x2_t' (vector of 2 'float64_t' values) for 1st argument
 58656 | __ai __attribute__((target("neon"))) float32x4_t vreinterpretq_f32_f64(float64x2_t __p0) {
       |                                                  ^                     ~~~~~~~~~~~~~~~~
In file included from /build/source/src/common/gsvector.cpp:4:
In file included from /build/source/src/common/gsvector.h:15:
/build/source/src/common/../common/gsvector_neon.h:2921:22: error: no matching function for call to 'vreinterpretq_f32_f64'
 2921 |     return GSVector4(vreinterpretq_f32_f64(vcgeq_f64(vreinterpretq_f64_f32(v4s), vreinterpretq_f64_f32(v.v4s))));
      |                      ^~~~~~~~~~~~~~~~~~~~~
/nix/store/axikx8yj4ha02kdq7zk3cyvzy9jxcl3d-clang-wrapper-19.1.5/resource-root/include/arm_neon.h:58656:50: note: candidate function not viable: no known conversion from 'uint64x2_t' (vector of 2 'uint64_t' values) to 'float64x2_t' (vector of 2 'float64_t' values) for 1st argument
 58656 | __ai __attribute__((target("neon"))) float32x4_t vreinterpretq_f32_f64(float64x2_t __p0) {
       |                                                  ^                     ~~~~~~~~~~~~~~~~
In file included from /build/source/src/common/gsvector.cpp:4:
In file included from /build/source/src/common/gsvector.h:15:
/build/source/src/common/../common/gsvector_neon.h:2933:22: error: no matching function for call to 'vreinterpretq_f32_f64'
 2933 |     return GSVector4(vreinterpretq_f32_f64(vcleq_f64(vreinterpretq_f64_f32(v4s), vreinterpretq_f64_f32(v.v4s))));
      |                      ^~~~~~~~~~~~~~~~~~~~~
/nix/store/axikx8yj4ha02kdq7zk3cyvzy9jxcl3d-clang-wrapper-19.1.5/resource-root/include/arm_neon.h:58656:50: note: candidate function not viable: no known conversion from 'uint64x2_t' (vector of 2 'uint64_t' values) to 'float64x2_t' (vector of 2 'float64_t' values) for 1st argument
 58656 | __ai __attribute__((target("neon"))) float32x4_t vreinterpretq_f32_f64(float64x2_t __p0) {
       |                                                  ^                     ~~~~~~~~~~~~~~~~
6 errors generated.
```
