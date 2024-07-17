From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] python312Packages.mpi4py: 3.1.6 -> 3.1.6-unstable-2024-07-08; rewrite
Date: Wed, 17 Jul 2024 10:17:15 +0000
Message-ID: <327444.r2182501952@nixpkgs.nixlore.dev>
In-Reply-To: <327444@nixpkgs.nixlore.dev>
References: <327444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327444#pullrequestreview-2182501952
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for investigating and avoiding all the MPI-support removal. Unfortunately `h5py-mpi` fails to build and breaks meep and other packages.
```
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for h5py-3.11.0-cp312-cp312-linux_x86_64.whl
  - mpi4py>=3.1.1 not satisfied by version 4.0.0.dev0
```
It may be sufficient to relax the version constraints maybe?

I have a nixpkgs-review running but it's also rebuilding torch and stuff and will take some time.
