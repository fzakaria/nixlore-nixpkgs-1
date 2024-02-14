From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `jaxlibWithCuda` on 23.11 does not use CUDA
Date: Wed, 14 Feb 2024 19:58:32 +0000
Message-ID: <282184.c1944499352@nixpkgs.nixlore.dev>
In-Reply-To: <282184@nixpkgs.nixlore.dev>
References: <282184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282184#issuecomment-1944499352
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, thanks for the tip @SomeoneSerge ! I wasn't able to find `cudaPackages.cccl` or `cccl`:
```
ubuntu@bitbop:~/nixpkgs$ nix-build -A cudaPackagesGoogle.cccl
error: attribute 'cccl' in selection path 'cudaPackagesGoogle.cccl' not found
       Did you mean nccl?
ubuntu@bitbop:~/nixpkgs$ nix-build -A cccl
error: attribute 'cccl' in selection path 'cccl' not found
       Did you mean one of ccal, cccc, ccl, rccl or abcl?
```
Perhaps it has a different attribute name?

Assuming a typo, I checked nccl which is already a dependency of jaxlib, but to no avail:
```
ubuntu@bitbop:~/nixpkgs$ nix-build -A cudaPackagesGoogle.nccl
/nix/store/5qap16w6v0q38qrikg59gxrgm9wbgdca-nccl-2.19.3-1
ubuntu@bitbop:~/nixpkgs$ sudo find /nix -type f -name "cublock_load.cuh"
ubuntu@bitbop:~/nixpkgs$ 
```

Perhaps I'm missing something?

Btw, draft PR started here: https://github.com/NixOS/nixpkgs/pull/288857
