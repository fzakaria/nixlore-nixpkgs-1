From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Package.mpi4py: align with upstream checkPhase
Date: Mon, 14 Apr 2025 11:18:47 +0000
Message-ID: <398388.c2801374967@nixpkgs.nixlore.dev>
In-Reply-To: <398388@nixpkgs.nixlore.dev>
References: <398388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398388#issuecomment-2801374967
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm I'm not sure about this... It seems to me like there are lots of failures that don't fail the build now, and produce lines like this:

These failure is due to pytest not run by mpiexec/prterun, some PRTR_/OMPI_ enviroment set by mpiCheckPhaseHook only work if program is run by mpiexec. for now these failure does not fail the build, so we need not worry about this.

> I also tested the `pytestCheckHook` approach with `mpich`, and haven't encountered failures everywhere, only in:

you can run single `pytest test/test_util_pool.py` either by setting pytestFlagsArray or develop in `nix develop`
and compare with simply run "python test/test_util_pool.py". The same for  demo/futures/test_futures.py.


To summarize: 
1. pytestCheckHook can not cover tests `mpiexec -n $nproc` with nproc>=2, and it does not benefit from some PRTR_/OMPI_ enviroment set by mpicheckPhaseHook.
2. pytestCheckHook is not fully compatible with unittest examples, it will throw a module not found error if the tests_*.py import itself. I encounter this error in petsc4py and slepc4py.
