From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python311Packages.{torch,torch-bin}: 2.3.1 -> 2.4.0
Date: Sun, 28 Jul 2024 20:40:10 +0000
Message-ID: <329836.c2254638040@nixpkgs.nixlore.dev>
In-Reply-To: <329836@nixpkgs.nixlore.dev>
References: <329836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329836#issuecomment-2254638040
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately torch is failing with:
```
-- Install configuration: "Release"
-- Set non-toolchain portion of runtime path of "/build/source/torch/bin/protoc-3.13.0.0" to "$ORIGIN/../lib64"
-- Set non-toolchain portion of runtime path of "/build/source/torch/lib/libc10.so" to "$ORIGIN"
-- Set non-toolchain portion of runtime path of "/build/source/torch/lib/libshm.so" to "$ORIGIN"
-- Set non-toolchain portion of runtime path of "/build/source/torch/bin/torch_shm_manager" to "$ORIGIN/../lib"
-- Set non-toolchain portion of runtime path of "/build/source/torch/lib/libtorch_python.so" to "$ORIGIN"
-- Set non-toolchain portion of runtime path of "/build/source/torch/lib/libtorch_cpu.so" to "$ORIGIN"
-- Set non-toolchain portion of runtime path of "/build/source/torch/lib/libtorch.so" to "$ORIGIN"
-- Set non-toolchain portion of runtime path of "/build/source/torch/lib/libtorch_global_deps.so" to "$ORIGIN"
CMake Error at caffe2/cmake_install.cmake:197 (file):
  file INSTALL cannot make directory
  "/nix/store/747rhv8hh2w8kqwyni7jcfqzxpldxxcv-python3-3.11.9/lib/python3.11/site-packages/caffe2":
  Permission denied.
Call Stack (most recent call first):
  cmake_install.cmake:112 (include)


FAILED: CMakeFiles/install.util 
cd /build/source/build && /nix/store/aqckch626lg0vxh41dabyzrq0jx7gdk5-cmake-3.29.6/bin/cmake -P cmake_install.cmake
ninja: build stopped: subcommand failed.

ERROR Backend subprocess exited when trying to invoke build_wheel
```
