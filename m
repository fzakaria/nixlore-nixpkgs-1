From: "mhpierre" <mhpierre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mpi: doesn't provide mpiexec/mpirun on Nixpkgs-24.11
Date: Sun, 26 Jan 2025 16:16:00 +0000
Message-ID: <376951.c2614489882@nixpkgs.nixlore.dev>
In-Reply-To: <376951@nixpkgs.nixlore.dev>
References: <376951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/376951#issuecomment-2614489882
X-GitHub-Login: mhpierre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, sorry.
So first, using Nixpkgs-24.11 in the following way:
```
nix build github:nixos/nixpkgs/nixos-24.11#mpi
```
a peak into `result/bin` shows:
```
mpic++       mpicc        mpicxx       mpif77       mpif90       mpifort      ompi_info    opal_wrapper
```

whereas using Unstable:
```
nix build github:nixos/nixpkgs/nixos-unstable#mpi
```
gives 
```
mpic++       mpicc        mpicxx       mpiexec      mpif77       mpif90       mpifort      mpirun       ompi_info    opal_wrapper oshrun
```
