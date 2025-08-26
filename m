From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mpi4py: skip spawn related tests
Date: Tue, 26 Aug 2025 19:14:58 +0000
Message-ID: <422871.c3225420598@nixpkgs.nixlore.dev>
In-Reply-To: <422871@nixpkgs.nixlore.dev>
References: <422871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422871#issuecomment-3225420598
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

staging upgrade broke mpi4py, at least we need
```
env.MPI4PY_TEST_SPAWN = if mpi.pname == "openmpi" then 0 else 1;
```
