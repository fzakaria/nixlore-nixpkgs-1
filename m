From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.torch: Fix torch
Date: Thu, 25 Jul 2024 18:37:27 +0000
Message-ID: <273536.c2251165133@nixpkgs.nixlore.dev>
In-Reply-To: <273536@nixpkgs.nixlore.dev>
References: <273536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273536#issuecomment-2251165133
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I don't have cuda on my system, and tried the binary of the gpu version. `torch::cuda_memory_stats()` returns a `message cuda not available!`. 

Trying the same binary on an non-nix installation of R (so using opensuse's package manager) of the same binary file (and still no cuda installed), I do get a list of memory statistics using `torch::cuda_memory_stats()`. As they explain in the documentation, the pre-compiled binary bundles everything, so no need to instal cuda. However, a nix-shell doesn't "see" my gpu so we would need this PR as a base to get it working using the gpu.

Or we just provide the cpu version, and let users deal with the gpu version, because it requires quite a lot of deps and is also hardware specific. If you don't have an nvidia gpu, you can't use the gpu version anyway, but can still take advantage of the cpu version... or we make two packages, a torch-cpu and a torch-gpu, and users install whatever they need. This way, we can have a smaller version of the package (torch-cpu) and still provide torch-gpu for nvidia users.

I will also close my PR, so we can keep the discussion in one place.
