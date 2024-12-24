From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lammps: Use cudaPackages.backendStdenv if needed
Date: Tue, 24 Dec 2024 12:55:29 +0000
Message-ID: <366528.c2561100869@nixpkgs.nixlore.dev>
In-Reply-To: <366528@nixpkgs.nixlore.dev>
References: <366528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366528#issuecomment-2561100869
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does lammps even have CUDA support at moment (I don't see any in the inputs)?

Not at the moment, but I add it in my personal overlays, via the `extraBuildInputs` argument.

> I wonder if it would not be more efficient to find a solution at the level of the CUDA packages (e.g. cudaPackages could expose a compatible stdenv?). Every package that uses CUDA should have a similar problem.

Yea I agree. Perhaps the @NixOS/cuda-maintainers will have an opinion on the matter. The only thing that is important to me is to help future usages of the package avoid the issue I encountered here: https://github.com/lammps/lammps/issues/4420 . Perhaps making `autoAddDriverRunpath` error early if the compiler version it finds is too high would be best (we can worry about making it's inclusion in `lammps` conditional afterwards).

> In any case, I would suggest to make the pinning of `stdenv` conditional if CUDA is present or not.

I agree with that too.
