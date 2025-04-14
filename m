From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Package.mpi4py: align with upstream checkPhase
Date: Mon, 14 Apr 2025 09:16:41 +0000
Message-ID: <398388.c2801020623@nixpkgs.nixlore.dev>
In-Reply-To: <398388@nixpkgs.nixlore.dev>
References: <398388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398388#issuecomment-2801020623
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar
`pytest test/test_util_pool.py` will throw module not found error "can not import test_util_pool" when building mpi4py with mpich,
switch to unittestCheckHook or run `python test/test_util_pool.py` bypass this error.

So i decide to follow the upstream check process in github ci. With this revised checkPhase, mpi4py should pass the checkPhase with both openmpi and mpich.

Also, can you help reviewing those comments and commit phases written with my poor english.
