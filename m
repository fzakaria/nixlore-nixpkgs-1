From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faiss: 1.7.4 -> 1.8.0
Date: Fri, 26 Jul 2024 14:52:46 +0000
Message-ID: <313192.c2252937377@nixpkgs.nixlore.dev>
In-Reply-To: <313192@nixpkgs.nixlore.dev>
References: <313192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313192#issuecomment-2252937377
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, it's the demo executable that the build stumbles on:

```
faiss> [100%] Linking CXX executable demo_ivfpq_indexing                                                                                                                                                             
faiss> /nix/store/2p1sq1nr09xr3xb1a9lrjgdanvk1aakb-binutils-2.42/bin/ld: ../faiss/gpu/libfaiss_gpu.a(GpuAutoTune.cpp.o): in function `faiss::gpu::GpuParameterSpace::initialize(faiss::Index const*)':
faiss> GpuAutoTune.cpp:(.text+0x413): undefined reference to `typeinfo for faiss::IndexShardsIVF'      
faiss> /nix/store/2p1sq1nr09xr3xb1a9lrjgdanvk1aakb-binutils-2.42/bin/ld: GpuAutoTune.cpp:(.text+0x
```

The static library builds fine, and maybe the downstream projects would if we disabled the demo?..

@afh I now noticed https://github.com/NixOS/nixpkgs/pull/277049/commits/3cdf3ed491bfbc66891d0451dcbceb9b06206774, is this somehow related to the current issue or is this something that comes next?
