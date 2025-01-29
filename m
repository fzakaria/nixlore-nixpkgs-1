From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mpi: Silent crashing on for multi-node jobs since NixOS-24.11
Date: Wed, 29 Jan 2025 14:51:44 +0000
Message-ID: <377616.c2621872228@nixpkgs.nixlore.dev>
In-Reply-To: <377616@nixpkgs.nixlore.dev>
References: <377616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377616#issuecomment-2621872228
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thus the problem could also be connected to the PMIx integration. Can you try to run this with an old-school nodefile instead of PMIx?

Tried `mpiexec --hostfile myhosts hostname` and it doesn't change anything :(
(with myhosts
```
node001 slots=2
node002 slots=2
```

I've also tried to run a bash script
```bash
#! /usr/bin/env bash
strace hostname
```
instead of prepending `strace` to `mpiexec`. This also gives no output, apparently MPI dies before it can even try to start the payload.
