From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mvapich: 2.3.7 -> 3.0
Date: Tue, 05 Mar 2024 14:46:10 +0000
Message-ID: <293499.r1917250030@nixpkgs.nixlore.dev>
In-Reply-To: <293499@nixpkgs.nixlore.dev>
References: <293499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293499#pullrequestreview-1917250030
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested some packages with `nix build --impure -L --expr 'with import (./default.nix) { overlays = [ (final: prev: { mpi = final.mvapich; }) ]; }; [ scalapack dbcsr cp2k fftwMpi haskellPackages.mpi-hs python3Packages.mpi4py ]'` in this branch:

  * mpi-hs expects `mvapich2` pkg-config, not `mvapich`. I will fix this upstream
  * scalapack passes some tests and then hangs (e.g. `xslu`, which also seems to make problems on x86_64-darwin?)
  * DBCSR passes 15/19 tests and then times out
