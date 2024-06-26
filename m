From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hashcat with CUDA is broken
Date: Wed, 26 Jun 2024 01:15:02 +0000
Message-ID: <310234.c2190329928@nixpkgs.nixlore.dev>
In-Reply-To: <310234@nixpkgs.nixlore.dev>
References: <310234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310234#issuecomment-2190329928
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is a regression from https://github.com/NixOS/nixpkgs/pull/301188 and https://github.com/NixOS/nixpkgs/pull/302845.
Hashcat puts `${cudaPackages.cudatoolkit}/lib` into `LD_LIBRARY_PATH` (this is bad btw, because `LD_LIBRARY_PATH` has higher priority than `DT_RUNPATH` which is correctly prefixed with `${addDriverRunpath.driverLink}/lib`). With the first PR, `cudatoolkit` becomes a `symlinkJoin` of a bunch of semi-automatically selected paths. With the second, a symlink to the stub slipped in at `${cudatoolkit}/lib/libcuda.so` because the `get{Dev,Lib,Static} cuda_cudart` now all resolve into the `cuda_cudart.out`, which ~~we absolutely must delete~~ contains symlinks to all outputs, and that includes `cuda_cudart.stubs`. CC @NixOS/cuda-maintainers
