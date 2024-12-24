From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lammps: Use cudaPackages.backendStdenv if needed
Date: Tue, 24 Dec 2024 11:50:31 +0000
Message-ID: <366528.c2561036835@nixpkgs.nixlore.dev>
In-Reply-To: <366528@nixpkgs.nixlore.dev>
References: <366528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366528#issuecomment-2561036835
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does lammps even have CUDA support at moment (I don't see any in the inputs)?
I wonder if it would not be more efficient to find a solution at the level of the CUDA packages (e.g. cudaPackages could expose a compatible stdenv?). Every package that uses CUDA should have a similar problem.
In any case, I would suggest to make the pinning of `stdenv` conditional if CUDA is present or not.
