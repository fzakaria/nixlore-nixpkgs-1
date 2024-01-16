From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onnx: Fix build
Date: Tue, 16 Jan 2024 08:42:40 +0000
Message-ID: <281011.c1893290216@nixpkgs.nixlore.dev>
In-Reply-To: <281011@nixpkgs.nixlore.dev>
References: <281011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281011#issuecomment-1893290216
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Scrumplex if you have some details on the build failures, I'm curious.

Some of them were unrelated.

`pythonPackages.pytorch-pfn-extras` doesn't like the updated version of setuptools
```
error: builder for '/nix/store/fk18mj5nrqjysbzibzxm7lb6wvawjl0r-python3.11-pytorch-pfn-extras-0.7.4.drv' failed with exit code 1;
       last 10 log lines:
       > writing dependency_links to pytorch_pfn_extras.egg-info/dependency_links.txt
       > writing requirements to pytorch_pfn_extras.egg-info/requires.txt
       > writing top-level names to pytorch_pfn_extras.egg-info/top_level.txt
       > writing manifest file 'pytorch_pfn_extras.egg-info/SOURCES.txt'
       > reading manifest file 'pytorch_pfn_extras.egg-info/SOURCES.txt'
       > adding license file 'LICENSE'
       > writing manifest file 'pytorch_pfn_extras.egg-info/SOURCES.txt'
       >
       > ERROR Missing dependencies:
       >      setuptools<64
```
`rocmPackages.mivisionx-cpu` and `rocmPackages.mivisionx-hip` fail to build
```
error: builder for '/nix/store/88y8azigm4q0chj4smz9ajkjggdh95wz-mivisionx-cpu-5.7.1.drv' failed with exit code 2;
       last 10 log lines:
       > /build/source/rocAL/rocAL/include/loaders/image/node_fused_jpeg_crop.h:55:14: warning: private field '_num_attempts' is not used [-Wunused-private-field]
       >     unsigned _num_attempts;
       >              ^
       > 1 warning generated.
       > 1 warning generated.
       > 1 warning generated.
       > 2 warnings generated.
       > 2 warnings generated.
       > make[1]: *** [CMakeFiles/Makefile2:399: rocAL/rocAL/CMakeFiles/rocal.dir/all] Error 2
       > make: *** [Makefile:166: all] Error 2
```
looking at the full log, the following errors appear:
```
[ 79%] Building CXX object rocAL/rocAL/CMakeFiles/rocal.dir/source/loaders/image/cifar10_data_loader.cpp.o
In file included from /build/source/rocAL/rocAL/source/decoders/video/hardware_video_decoder.cpp:25:
In file included from /build/source/rocAL/rocAL/include/decoders/video/hardware_video_decoder.h:25:
In file included from /build/source/rocAL/rocAL/include/decoders/video/video_decoder.h:31:
In file included from /nix/store/jsj68rdhxkjnl5dz014aalrqz02mk70p-ffmpeg-4.4.4-dev/include/libavutil/imgutils.h:30:
In file included from /nix/store/jsj68rdhxkjnl5dz014aalrqz02mk70p-ffmpeg-4.4.4-dev/include/libavutil/avutil.h:296:
/nix/store/jsj68rdhxkjnl5dz014aalrqz02mk70p-ffmpeg-4.4.4-dev/include/libavutil/common.h:30:2: error: missing -D__STDC_CONSTANT_MACROS / #define __STDC_CONSTANT_MACROS
#error missing -D__STDC_CONSTANT_MACROS / #define __STDC_CONSTANT_MACROS
 ^
[ 80%] Building CXX object rocAL/rocAL/CMakeFiles/rocal.dir/source/loaders/image/image_loader.cpp.o
[ 80%] Building CXX object rocAL/rocAL/CMakeFiles/rocal.dir/source/loaders/image/image_loader_sharded.cpp.o
In file included from /build/source/rocAL/rocAL/source/decoders/video/ffmpeg_video_decoder.cpp:25:
In file included from /build/source/rocAL/rocAL/include/decoders/video/ffmpeg_video_decoder.h:25:
In file included from /build/source/rocAL/rocAL/include/decoders/video/video_decoder.h:31:
In file included from /nix/store/jsj68rdhxkjnl5dz014aalrqz02mk70p-ffmpeg-4.4.4-dev/include/libavutil/imgutils.h:30:
In file included from /nix/store/jsj68rdhxkjnl5dz014aalrqz02mk70p-ffmpeg-4.4.4-dev/include/libavutil/avutil.h:296:
/nix/store/jsj68rdhxkjnl5dz014aalrqz02mk70p-ffmpeg-4.4.4-dev/include/libavutil/common.h:30:2: error: missing -D__STDC_CONSTANT_MACROS / #define __STDC_CONSTANT_MACROS
#error missing -D__STDC_CONSTANT_MACROS / #define __STDC_CONSTANT_MACROS
 ^
```
`onnxruntime` fails to build
```
[ 27%] Building CXX object CMakeFiles/onnxruntime_session.dir/build/source/onnxruntime/core/session/inference_session.cc.o
/build/source/onnxruntime/core/session/environment.cc: In lambda function:
/build/source/onnxruntime/core/session/environment.cc:283:61: error: 'all_tensor_types_with_bfloat' is not a member of 'onnx::OpSchema'
  283 |       std::vector<std::string> all_tensor_types = OpSchema::all_tensor_types_with_bfloat();
      |                                                             ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
[ 27%] Building CXX object CMakeFiles/onnxruntime_framework.dir/build/source/onnxruntime/core/framework/feeds_fetches_manager.cc.o
```
`pythonPackages.mmengine` freezes during its checkPhase for me. I let the nixpkgs-review above run for 9 hours on a machine wait a 5800X3D CPU until I finally killed the pytest process
