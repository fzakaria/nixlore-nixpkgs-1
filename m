From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rpcs3
Date: Sat, 31 May 2025 13:10:06 +0000
Message-ID: <412567.c2925165832@nixpkgs.nixlore.dev>
In-Reply-To: <412567@nixpkgs.nixlore.dev>
References: <412567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412567#issuecomment-2925165832
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
CMake Warning (dev) at 3rdparty/glslang/glslang/CMakeLists.txt:197 (find_package):
  Policy CMP0146 is not set: The FindCUDA module is removed.  Run "cmake
  --help-policy CMP0146" for policy details.  Use the cmake_policy command to
  set the policy and suppress this warning.

Call Stack (most recent call first):
  /nix/store/3lj58lqpqsnzcl2jl4vbx8jjg8y219f4-opencv-4.11.0/lib/cmake/opencv4/OpenCVConfig.cmake:108 (find_host_package)
  3rdparty/opencv/CMakeLists.txt:7 (find_package)
This warning is for project developers.  Use -Wno-dev to suppress it.
```

Okay, the `glslang` part is a red herring. Both OpenCV and glslang provide a `find_host_package()` function and `glslang`'s is defined first (both do the same thing so this is technically fine).

OpenCV shouldn't be using FindCUDA since https://github.com/opencv/opencv/pull/23021 so I'm not entirely sure what's going here, but I also haven't looked too deeply.

I'm also not sure how much help I can be because I have no nvidia systems available to me.
