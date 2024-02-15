From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `jaxlibWithCuda` on 23.11 does not use CUDA
Date: Thu, 15 Feb 2024 00:23:40 +0000
Message-ID: <282184.c1945147385@nixpkgs.nixlore.dev>
In-Reply-To: <282184@nixpkgs.nixlore.dev>
References: <282184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282184#issuecomment-1945147385
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>    20 | #include "cub/block/block_load.cuh"

Not "cublock_load.cuh"?

```
❯ nix build -f . --arg config '{ allowUnfree = true; cudaSupport = true; }' cudaPackages.cuda_cccl -o cccl -L
❯ fd block_load cccl/
cccl/include/cub/block/block_load.cuh
```
