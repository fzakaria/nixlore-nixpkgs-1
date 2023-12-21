From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cudaPackages: enable cross-compilation
Date: Thu, 21 Dec 2023 09:55:03 +0000
Message-ID: <275560.c1865968553@nixpkgs.nixlore.dev>
In-Reply-To: <275560@nixpkgs.nixlore.dev>
References: <275560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275560#issuecomment-1865968553
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are the extra moves, renames, and changes in the manifests (including releases.nix &c) required?

The files can stay where they are, but the changes to the `releases.nix` expressions are needed (the un-nesting of the attribute sets).

I moved them because I felt it made more sense for them to be in the same directory as the thing which is reading and processing them (same reason why `gpus.nix` and `nvcc-compatibilities.nix` were moved).

> The part reducing the number of `evalModules` calls can be probably moved out into its own PR, and I'd imagine it'll have fewer blockers than splicing or modifications to the top-level config (well I guess, techincally, this PR doesn't declare anything in there, but still)

I'm actually not sure it can be without larger changes -- part of the reason I'm able to evaluate it only once is because `all-packages.nix` now uses `callPackage` once on `cuda-packages.nix` and then `inherit`s the different versions of the CUDA package sets from it. 

That's only possible now because `cuda-packages.nix` generates all of the different versions of the package set. Without those changes, we'd still be using `callPackage` to create each version of the CUDA package set, which would mean evaluating the modules once for each version we create.

That and the fact that without the other changes in the PR, it's still being evaluated by each set of packages (that is, the CUDA redistributables, CuDNN, CuTensor, and TensorRT all evaluate the modules without the changes in this PR).
