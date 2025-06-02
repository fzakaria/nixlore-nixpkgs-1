From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtorch-bin: 2.5.0 -> 2.7.0
Date: Mon, 02 Jun 2025 14:11:53 +0000
Message-ID: <412902.c2930926501@nixpkgs.nixlore.dev>
In-Reply-To: <412902@nixpkgs.nixlore.dev>
References: <412902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412902#issuecomment-2930926501
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
NIXPKGS_ALLOW_UNFREE=1 nix-build . -A libtorch-bin.tests --arg config '{ cudaSupport = true; }'
```

fails with

```
libtorch-test> -- Found CUDA: /nix/store/b2x470hxc43c4k6ajpq1yfp10i4yaf05-cuda-merged-12.8-unsplit (found version "12.8")
libtorch-test> -- The CUDA compiler identification is unknown
libtorch-test> CMake Error at /nix/store/wphngc22a7aphbp5pi5jqmqlsqmisgn5-cmake-3.31.6/share/cmake-3.31/Modules/CMakeDetermineCUDACompiler.cmake:266 (message):
libtorch-test>   Failed to detect a default CUDA architecture.
libtorch-test>
libtorch-test>
libtorch-test>
libtorch-test>   Compiler output:
libtorch-test>
libtorch-test> Call Stack (most recent call first):
libtorch-test>   /nix/store/83kan5m01a805nwg0rvfzii9z758ly01-libtorch-2.7.0-dev/share/cmake/Caffe2/public/cuda.cmake:47 (enable_language)
libtorch-test>   /nix/store/83kan5m01a805nwg0rvfzii9z758ly01-libtorch-2.7.0-dev/share/cmake/Caffe2/Caffe2Config.cmake:86 (include)
libtorch-test>   /nix/store/83kan5m01a805nwg0rvfzii9z758ly01-libtorch-2.7.0-dev/share/cmake/Torch/TorchConfig.cmake:68 (find_package)
libtorch-test>   CMakeLists.txt:2 (find_package)
libtorch-test>
libtorch-test>
libtorch-test> -- Configuring incomplete, errors occurred!
```

but i checked and this also happens on master, hence this is not a regression
