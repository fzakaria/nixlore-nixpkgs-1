From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] sanitiseHeaderPathsHook: init
Date: Sat, 26 Jul 2025 08:18:12 +0000
Message-ID: <418819.c3121487648@nixpkgs.nixlore.dev>
In-Reply-To: <418819@nixpkgs.nixlore.dev>
References: <418819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418819#issuecomment-3121487648
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First example I found in nixpkgs:

```
$ nix-build -E "with import ./. { config = { cudaSupport = true; allowUnfree = true; }; }; magma-cuda-static"
[...]
Running phase: buildPhase
[...]
[347/3492] Building CUDA object CMakeFiles/magma.dir/magmablas/zgemv_conj.cu.o
[...]
buildPhase completed in 21 minutes 55 seconds
Running phase: installPhase
[...]
[1/1324] Building CUDA object CMakeFiles/magma.dir/magmablas/zgemv_conj.cu.o
[...]
installPhase completed in 22 minutes 44 seconds
```

Full log: https://gist.github.com/danieldk/97eceeb9568968b0af290c136d5b78e6

`nccl`, which is built as a dependency of magma also does not seem to be happy about it (though seems more harmless in the `nccl` case). Outputting a lot of:

```
Compiling       src/device/common.cu
realpath: /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gcc-14.3.0/include/c++/14.3.0/bits/memoryfwd.h: No such file or directory
realpath: /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gcc-14.3.0/include/c++/14.3.0/x86_64-unknown-linux-gnu/bits/gthr-default.h: No such file or directory
realpath: /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gcc-14.3.0/include/c++/14.3.0/iosfwd: No such file or directory
realpath: /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gcc-14.3.0/include/c++/14.3.0/bits/postypes.h: No such file or directory
realpath: /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gcc-14.3.0/include/c++/14.3.0/bits/stringfwd.h: No such file or directory
realpath: /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gcc-14.3.0/include/c++/14.3.0/cwchar: No such file or directory
realpath: /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gcc-14.3.0/include/c++/14.3.0/chrono: No such file or directory
realpath: /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gcc-14.3.0/include/c++/14.3.0/iterator: No such file or directory
```
