From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.torch: Fix torch
Date: Fri, 26 Jul 2024 19:24:57 +0000
Message-ID: <273536.c2253339954@nixpkgs.nixlore.dev>
In-Reply-To: <273536@nixpkgs.nixlore.dev>
References: <273536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273536#issuecomment-2253339954
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @b-rodrigues, thanks for testing the GPU version, I had hoped that your simple fix would also work for GPU, it would have made maintenance much easier. Which Nvidia GPU did you test with? I had access to a GTX 3070, and ran it on a range of GPUs in a HPC cluster, A100, H100 and maybe an L45 if I recall correctly.
> 
> Could you try out one more thing before abandoning your approach?
> 
> It sounds like you were using Nix inside Opensuse, and not NixOS. Is that correct? If so, please try again, but with [nix-gl-host](https://github.com/numtide/nix-gl-host), eg `nixglhost R -e "torch::cuda_memory_stats()"`. If you need more support using `nix-gl-host`, please ask, I can provide more details.
> 
> Torch bundled by this PR only worked on a HPC running CentOS when I added `nix-gl-host` before my call to `R`. The reason is that Nix outside of NixOS does not really provide access to the system graphics drivers, and software bundled in nix is modified to not look outside of Nix for external dependencies. It took some troubleshooting to figure that out, as I didn't have to use `nix-gl-host` on my local dev machine running NixOS.


Amazing, that seems to work! I wrote the following shell.nix:

```
{ pkgs ? import "/home/b-rodrigues/Documents/github_repos/nixpkgs" { }, lib ? pkgs.lib }:

let
 nixglhost-sources = pkgs.fetchFromGitHub {
   owner = "numtide";
   repo = "nix-gl-host";
   rev = "main";
   # Replace this with the hash Nix will complain about, TOFU style.
   hash = "sha256-e3EAKVsrmuC4NwEEpAU6nS4LgNoGH/7fgax1eUtxz18=";
 };

 nixglhost = pkgs.callPackage "${nixglhost-sources}/default.nix" { };

in pkgs.mkShell {
  buildInputs = [
    nixglhost
    pkgs.rPackages.torch
    pkgs.R
  ];
}
```

and then used `nix-shell shell.nix`. Once in the shell, I ran `nixglhost R` and then `torch::cuda_memory_stats()` returned:

```
List of 13
 $ num_alloc_retries   : num 0
 $ num_ooms            : num 0
 $ max_split_size      : num -1
 $ oversize_allocations:List of 4
  ..$ current  : num 0
  ..$ peak     : num 0
  ..$ allocated: num 0
  ..$ freed    : num 0
 $ oversize_segments   :List of 4
  ..$ current  : num 0
  ..$ peak     : num 0
  ..$ allocated: num 0
  ..$ freed    : num 0
 $ allocation          :List of 3
  ..$ all       :List of 4
  .. ..$ current  : num 1
  .. ..$ peak     : num 1
  .. ..$ allocated: num 1
  .. ..$ freed    : num 0
  ..$ small_pool:List of 4
  .. ..$ current  : num 1
  .. ..$ peak     : num 1
  .. ..$ allocated: num 1
  .. ..$ freed    : num 0
  ..$ large_pool:List of 4
  .. ..$ current  : num 0
  .. ..$ peak     : num 0
  .. ..$ allocated: num 0
  .. ..$ freed    : num 0
 $ segment             :List of 3
  ..$ all       :List of 4
  .. ..$ current  : num 1
  .. ..$ peak     : num 1
  .. ..$ allocated: num 1
  .. ..$ freed    : num 0
  ..$ small_pool:List of 4
  .. ..$ current  : num 1
  .. ..$ peak     : num 1
  .. ..$ allocated: num 1
  .. ..$ freed    : num 0
  ..$ large_pool:List of 4
  .. ..$ current  : num 0
  .. ..$ peak     : num 0
  .. ..$ allocated: num 0
  .. ..$ freed    : num 0
 $ active              :List of 3
  ..$ all       :List of 4
  .. ..$ current  : num 1
  .. ..$ peak     : num 1
  .. ..$ allocated: num 1
  .. ..$ freed    : num 0
  ..$ small_pool:List of 4
  .. ..$ current  : num 1
  .. ..$ peak     : num 1
  .. ..$ allocated: num 1
  .. ..$ freed    : num 0
  ..$ large_pool:List of 4
  .. ..$ current  : num 0
  .. ..$ peak     : num 0
  .. ..$ allocated: num 0
  .. ..$ freed    : num 0
 $ inactive_split      :List of 3
  ..$ all       :List of 4
  .. ..$ current  : num 1
  .. ..$ peak     : num 1
  .. ..$ allocated: num 1
  .. ..$ freed    : num 0
  ..$ small_pool:List of 4
  .. ..$ current  : num 1
  .. ..$ peak     : num 1
  .. ..$ allocated: num 1
  .. ..$ freed    : num 0
  ..$ large_pool:List of 4
  .. ..$ current  : num 0
  .. ..$ peak     : num 0
  .. ..$ allocated: num 0
  .. ..$ freed    : num 0
 $ allocated_bytes     :List of 3
  ..$ all       :List of 4
  .. ..$ current  : num 512
  .. ..$ peak     : num 512
  .. ..$ allocated: num 512
  .. ..$ freed    : num 0
  ..$ small_pool:List of 4
  .. ..$ current  : num 512
  .. ..$ peak     : num 512
  .. ..$ allocated: num 512
  .. ..$ freed    : num 0
  ..$ large_pool:List of 4
  .. ..$ current  : num 0
  .. ..$ peak     : num 0
  .. ..$ allocated: num 0
  .. ..$ freed    : num 0
 $ reserved_bytes      :List of 3
  ..$ all       :List of 4
  .. ..$ current  : num 2097152
  .. ..$ peak     : num 2097152
  .. ..$ allocated: num 2097152
  .. ..$ freed    : num 0
  ..$ small_pool:List of 4
  .. ..$ current  : num 2097152
  .. ..$ peak     : num 2097152
  .. ..$ allocated: num 2097152
  .. ..$ freed    : num 0
  ..$ large_pool:List of 4
  .. ..$ current  : num 0
  .. ..$ peak     : num 0
  .. ..$ allocated: num 0
  .. ..$ freed    : num 0
 $ active_bytes        :List of 3
  ..$ all       :List of 4
  .. ..$ current  : num 512
  .. ..$ peak     : num 512
  .. ..$ allocated: num 512
  .. ..$ freed    : num 0
  ..$ small_pool:List of 4
  .. ..$ current  : num 512
  .. ..$ peak     : num 512
  .. ..$ allocated: num 512
  .. ..$ freed    : num 0
  ..$ large_pool:List of 4
  .. ..$ current  : num 0
  .. ..$ peak     : num 0
  .. ..$ allocated: num 0
  .. ..$ freed    : num 0
 $ inactive_split_bytes:List of 3
  ..$ all       :List of 4
  .. ..$ current  : num 2096640
  .. ..$ peak     : num 2096640
  .. ..$ allocated: num 2096640
  .. ..$ freed    : num 0
  ..$ small_pool:List of 4
  .. ..$ current  : num 2096640
  .. ..$ peak     : num 2096640
  .. ..$ allocated: num 2096640
  .. ..$ freed    : num 0
  ..$ large_pool:List of 4
  .. ..$ current  : num 0
  .. ..$ peak     : num 0
  .. ..$ allocated: num 0
  .. ..$ freed    : num 0
 - attr(*, "class")= chr "cuda_memory_stats"
```

trying to run `torch::cuda_memory_stats()` by running first `R` instead of `nixglhost R` results in the following:

```
Error in `torch::cuda_memory_stats()`:
! CUDA is not available.
```

that's pretty neat. Should we go with the binary route then?

> Regarding two packages versus one package, I think the way to approach it is to check for CUDA. If the user has
> 
> ```
> config.cudaSupport = true;
> ```
> 
> then provide the GPU accelerated version, otherwise provide the CPU-only version.

but that config is only for NixOS right? How could we do it for non-NixOS Nix package managers users?
