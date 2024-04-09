From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.Rhisat2: fix build
Date: Tue, 09 Apr 2024 19:53:59 +0000
Message-ID: <302192.c2045949159@nixpkgs.nixlore.dev>
In-Reply-To: <302192@nixpkgs.nixlore.dev>
References: <302192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302192#issuecomment-2045949159
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't build on aarch64-linux:

```
g++: error: unrecognized command-line option '-m64'
g++: error: unrecognized command-line option '-msse2'
make: *** [Makefile:363: hisat2-build-s] Error 1
ERROR: compilation failed for package 'Rhisat2'
* removing '/nix/store/c4p14lc9a2qgj8pzr2xdcnaf44dgmb1c-r-Rhisat2-1.18.0/library/Rhisat2'
error: builder for '/nix/store/vchryn0rxw0jciqq2wh0rs4xf8br96py-r-Rhisat2-1.18.0.drv' failed with exit code 1;
       last 10 log lines:
       > -fno-strict-aliasing -DHISAT2_VERSION="\"2.2.1\"" -DBUILD_HOST="\"localhost\"" -DBUILD_TIME="\"Tue Apr  9 19:51:52 UTC 2024\"" -DCOMPILER_VERSION="\"`/nix/store/49nb1m1ysq0vx31qp94alpmi6ccsq9l3-gcc-wrapper-13.2.0/bin/g++ -v 2>&1 | tail -1`\"" -D_LARGEFILE_SOURCE -D_FILE_OFFSET_BITS=64 -D_GNU_SOURCE  -DBOWTIE_MM  -DUSESIMDE -DBOWTIE2 -DNDEBUG -Wall -DMASSIVE_DATA_RLCSA \
       > -I. -I third_party \
       > -o hisat2-build-s hisat2_build.cpp \
       > ccnt_lut.cpp ref_read.cpp alphabet.cpp shmem.cpp edit.cpp gfm.cpp reference.cpp ds.cpp multikey_qsort.cpp limit.cpp random_source.cpp tinythread.cpp diff_sample.cpp hisat2_build_main.cpp \
       > -lpthread
       > g++: error: unrecognized command-line option '-m64'
       > g++: error: unrecognized command-line option '-msse2'
       > make: *** [Makefile:363: hisat2-build-s] Error 1
       > ERROR: compilation failed for package 'Rhisat2'
       > * removing '/nix/store/c4p14lc9a2qgj8pzr2xdcnaf44dgmb1c-r-Rhisat2-1.18.0/library/Rhisat2'
       For full logs, run 'nix log /nix/store/vchryn0rxw0jciqq2wh0rs4xf8br96py-r-Rhisat2-1.18.0.drv'.

```

guess this would need some specific fix for aarch64-linux, but this could be addressed in another PR.
