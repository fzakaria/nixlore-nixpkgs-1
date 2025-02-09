From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dragmap: fix compilation issue
Date: Sun, 09 Feb 2025 23:03:53 +0000
Message-ID: <380749.c2646643151@nixpkgs.nixlore.dev>
In-Reply-To: <380749@nixpkgs.nixlore.dev>
References: <380749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380749#issuecomment-2646643151
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failures on `*-darwin`:
```
Running phase: buildPhase
build flags: SHELL=/nix/store/69mz5vmvbjxdxksqj85fbhwfhbmybcgj-bash-5.2p37/bin/bash
making /private/tmp/nix-build-dragmap-1.3.0.drv-0/source/build/release/compare.o
clang++: error: unknown argument: '-fpredictive-commoning'
clang++: error: unknown argument: '-fipa-cp-clone'
clang++: error: unknown argument: '-ftree-phiprop'
clang++: error: optimization flag '-fgcse-after-reload' is not supported [-Werror,-Wignored-optimization-argument]
clang++: error: optimization flag '-funswitch-loops' is not supported [-Werror,-Wignored-optimization-argument]
clang++: error: optimization flag '-fvect-cost-model' is not supported [-Werror,-Wignored-optimization-argument]
make: *** [/private/tmp/nix-build-dragmap-1.3.0.drv-0/source/make/program.mk:14: /private/tmp/nix-build-dragmap-1.3.0.drv-0/source/build/release/compare.o] Error 1
```

and on `aarch64-linux`:
```
Running phase: buildPhase
build flags: SHELL=/nix/store/ck4s3x3jvml21zpny04xg7fbi8qpxjax-bash-5.2p37/bin/bash
making /build/source/build/release/compare.o
g++: error: unrecognized command-line option '-msse4.2'
g++: error: unrecognized command-line option '-mavx2'
make: *** [/build/source/make/program.mk:14: /build/source/build/release/compare.o] Error 1
```
