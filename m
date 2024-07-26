From: "PhDyellow" <PhDyellow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.torch: Fix torch
Date: Fri, 26 Jul 2024 02:04:10 +0000
Message-ID: <273536.c2251829252@nixpkgs.nixlore.dev>
In-Reply-To: <273536@nixpkgs.nixlore.dev>
References: <273536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273536#issuecomment-2251829252
X-GitHub-Login: PhDyellow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@b-rodrigues, thanks for testing the GPU version, I had hoped that your simple fix would also work for GPU, it would have made maintenance much easier. Which Nvidia GPU did you test with? I had access to a GTX 3070, and ran it on a range of GPUs in a HPC cluster, A100, H100 and maybe an L45 if I recall correctly.

Could you try out one more thing before abandoning your approach? 

It sounds like you were using Nix inside Opensuse, and not NixOS. Is that correct? If so, please try again, but with [nix-gl-host](https://github.com/numtide/nix-gl-host), eg `nixglhost R -e "torch::cuda_memory_stats()"`. If you need more support using `nix-gl-host`, please ask, I can provide more details.

Torch bundled by this PR only worked on a HPC running CentOS when I added `nix-gl-host` before my call to `R`. The reason is that Nix outside of NixOS does not really provide access to the system graphics drivers, and software bundled in nix is modified to not look outside of Nix for external dependencies. It took some troubleshooting to figure that out, as I didn't have to use `nix-gl-host` on my local dev machine running NixOS.
