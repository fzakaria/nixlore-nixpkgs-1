From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] petsc: refactor and add petsc4py support
Date: Fri, 14 Feb 2025 11:27:03 +0000
Message-ID: <379406.c2659060799@nixpkgs.nixlore.dev>
In-Reply-To: <379406@nixpkgs.nixlore.dev>
References: <379406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379406#issuecomment-2659060799
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Squashing the last three commit into the first one cause a great rebase conflict due to the nix-format commit in the way.
So i just squashing them into a standalone one.

Note for the last two commit 
- hdf5 -> hdf5-fortran-mpi : petsc offers fortran and mpi binding thus the latter is more appropriate
- hdf5 -> by defautl true: commonly used, one can see they are compiled in by default in Debian Source and Aur
      1. https://sources.debian.org/src/petsc/3.22.2%2Bdfsg1-1/debian/rules/#L154
      2. https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=petsc
- optimized -> by default true: Software and Projects who uses petsc would always like a release build
