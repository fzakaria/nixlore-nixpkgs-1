From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [WIP] prrte/pmix: major updates
Date: Sun, 06 Jul 2025 06:00:46 +0000
Message-ID: <411370.c3040976563@nixpkgs.nixlore.dev>
In-Reply-To: <411370@nixpkgs.nixlore.dev>
References: <411370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411370#issuecomment-3040976563
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# For pmix/prrte
we can add something similar in openmpi to ensure reproducible build. See 
https://github.com/openpmix/openpmix/blob/v6.0.0/docs/release-notes.rst
https://github.com/openpmix/prrte/blob/v4.0.0/docs/release-notes.rst
```
  env = {
    USER = "nixbld";
    HOSTNAME = "localhost";
    // SOURCE_DATE_EPOCH = "315532800";
  };
```
Note env SOURCE_DATE_EPOCH is set by default in stdenv, we do not need this in pmix/prrte/openmpi. See https://github.com/NixOS/nixpkgs/blob/06081e801df96e17395af88f2504f0b2135be88a/doc/stdenv/stdenv.chapter.md?plain=1#L1425-L1427

# For openmpi/python3Packages.mpi4py
1. openmpi 5.0.8 is available now, we can upgrade to 5.0.8 directly
2. mpi4py stuck for some spawn related tests, we can add
```
  # skip spawn tests
  env.MPI4PY_TEST_SPAWN = mpi.pname != "openmpi";
```
to skip these tests. See https://github.com/mpi4py/mpi4py/issues/545#issuecomment-2343011460
