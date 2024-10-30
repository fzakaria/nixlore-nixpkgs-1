From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sunshine won't work with Cuda
Date: Wed, 30 Oct 2024 22:29:57 +0000
Message-ID: <305891.c2448578247@nixpkgs.nixlore.dev>
In-Reply-To: <305891@nixpkgs.nixlore.dev>
References: <305891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305891#issuecomment-2448578247
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> cudart_static

Might as well let it use the static library. If you just pass `(lib.getDev cuda_cudart)` to `buildInputs` it'll propagate `cuda_cudart.static`; with `.dev` you won't have to list all other outputs explicitly; unless sunshine overrides some flags in a way that breaks FindCUDAToolkit.cmake or enable_language(CUDA) this should just work. If it doesn't, you could just add `-L${lib.getStatic cuda_cudart}/lib`

Instead of `${cudatoolkit}/bin/nvcc` best to use `(lib.getExe cuda_nvcc)`

> "-DCMAKE_CUDA_FLAGS=-cudart=shared

I suppose these are nvcc flags. Does it make a difference if you use `--cudart` over `-cudart`?

> cudadevrt

`${lib.getStatic cuda_cudart}/lib/libcudadevrt.a`

P.S. Nice work!
