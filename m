From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ginkgo-hpc: init at 1.6.0
Date: Sun, 15 Oct 2023 12:02:26 +0000
Message-ID: <261155.c1763367993@nixpkgs.nixlore.dev>
In-Reply-To: <261155@nixpkgs.nixlore.dev>
References: <261155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261155#issuecomment-1763367993
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for working on this. Since this is in draft stage, I leave some general comments here to help with future iterations:
> 
>     * New packages should go into `/pkgs/by-name/...` (see https://github.com/NixOS/rfcs/blob/master/rfcs/0140-simple-package-paths.md)
> 
>     * Please use `lib.getDev` instead of `pkname.dev` if you need to find headers.
> 
>     * Instead of making the build of docs, examples, etc. optional, I would recommend to rather use  multiple outputs.
> 
>     * Please consider to split up the PR into several PRs. That makes it easier to review.
> 
>     * What is `pmix-5` needed for at the moment ? I would rather go with having only version (if possible). OpenMPI is only compatible with pmix-3 (if I remember correctly). PMix is tightly coupled to MPI and Slurm. Thus openmpi and pmix should be updated together once openmpi-5 is released.

``pmix_5`` is needed because ``openmpi-rocm`` overrides ``openmpi`` to use the ``5.0.x`` branch, which is required for working ROCm support. We can remove most of this override as well as ``pmix_5`` once ``openmpi 5.0`` is released.
To clarify a bit further; ``openmpi 5.0`` requires ``pmix 5.0``
