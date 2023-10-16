From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pmix_5: init at 5.0.1, {ucx,ucc,openmpi}: add rocm support
Date: Mon, 16 Oct 2023 16:39:02 +0000
Message-ID: <261315.r1680345130@nixpkgs.nixlore.dev>
In-Reply-To: <261315@nixpkgs.nixlore.dev>
References: <261315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261315#pullrequestreview-1680345130
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I am not sure it is the best way to now have a <ucx,ucc,mpi>-cuda, <ucx,ucc,mpi>-rocm, <ucx,ucc,mpi>-nogpu package set. Btw. hwloc, also has CUDA support and probably should be built with it.
I see the following alternatives:
1. Do not define the GPU package versions, but use an external overlay. Probably less user friendly, because need to know which packages to you need override.
2. Use `nixpkgs.config.cudaSupport` to define how a package should be built (and do the same thing for rocm, e.g. `nixpkgs.config.rocmSupport`).

Number 2 is probably better. This would require that we consistently use
`config.cudaSupport`/`config.rocmSupport` in the function parameters to decide if cuda/rocm should be used by default. It should not be too much work and
I think this yields a more consistent solution.
I can setup a draft for this to show you what I mean.
