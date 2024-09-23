From: "expenses" <expenses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: libtorch
Date: Mon, 23 Sep 2024 16:32:01 +0000
Message-ID: <341931.c2368795721@nixpkgs.nixlore.dev>
In-Reply-To: <341931@nixpkgs.nixlore.dev>
References: <341931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341931#issuecomment-2368795721
X-GitHub-Login: expenses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @mse63, I've made a start here: https://github.com/NixOS/nixpkgs/compare/master...expenses:nixpkgs:libtorch-src. It _almost_ works, but fails in the `installPhase` due to this error:
```
error: builder for '/nix/store/xlvi49q70qb77c7yfwpx74dnyp8llzic-libtorch.drv' failed with exit code 2;
       last 10 log lines:
       > -- Set non-toolchain portion of runtime path of "/nix/store/1icla0nl2k9fzcw4fwvgnprgvxqg138z-libtorch/bin/protoc-3.13.0.0" to "$ORIGIN/..//nix/store/1icla0nl2k9fzcw4fwvgnprgvxqg138z-libtorch/lib"
       > CMake Error at third_party/protobuf/cmake/cmake_install.cmake:1721 (file):
       >   file INSTALL cannot find
       >   "/build/source/build/third_party/protobuf/cmake//nix/store/1icla0nl2k9fzcw4fwvgnprgvxqg138z-libtorch/lib/cmake/protobuf":
       >   No such file or directory.
       > Call Stack (most recent call first):
       >   cmake_install.cmake:47 (include)
       >
       >
       > make: *** [Makefile:110: install] Error 1
       For full logs, run 'nix log /nix/store/xlvi49q70qb77c7yfwpx74dnyp8llzic-libtorch.drv'.
```

I imagine that this is easily patched. Building takes a long time, libtorch with submodules is around 2GB and I believe there are around 7000 compilation units.
