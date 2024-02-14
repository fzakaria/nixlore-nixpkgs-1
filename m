From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `jaxlibWithCuda` on 23.11 does not use CUDA
Date: Wed, 14 Feb 2024 19:59:54 +0000
Message-ID: <282184.c1944501158@nixpkgs.nixlore.dev>
In-Reply-To: <282184@nixpkgs.nixlore.dev>
References: <282184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282184#issuecomment-1944501158
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oop, found `cudaPackages.cuda_cccl`, but not finding that header file sadly:
```
ubuntu@bitbop:~/nixpkgs$ nix-build -A cudaPackagesGoogle.cuda_cccl
these 2 paths will be fetched (1.15 MiB download, 12.74 MiB unpacked):
  /nix/store/r9677wlkn8bq9idbr2f3gwqpnjzagp4h-cuda_cccl-11.8.89
  /nix/store/30cq1zsb0a5a2xkca1jkn7gliyjbswsg-cuda_cccl-11.8.89-dev
copying path '/nix/store/30cq1zsb0a5a2xkca1jkn7gliyjbswsg-cuda_cccl-11.8.89-dev' from 'https://cuda-maintainers.cachix.org'...
copying path '/nix/store/r9677wlkn8bq9idbr2f3gwqpnjzagp4h-cuda_cccl-11.8.89' from 'https://cuda-maintainers.cachix.org'...
/nix/store/r9677wlkn8bq9idbr2f3gwqpnjzagp4h-cuda_cccl-11.8.89
ubuntu@bitbop:~/nixpkgs$ sudo find /nix -type f -name "cublock_load.cuh"
ubuntu@bitbop:~/nixpkgs$ 
```
