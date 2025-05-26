From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kaminpar: init at 3.5.1
Date: Mon, 26 May 2025 13:31:02 +0000
Message-ID: <394871.rc2107366943@nixpkgs.nixlore.dev>
In-Reply-To: <394871.rc2107331079@nixpkgs.nixlore.dev>
References: <394871@nixpkgs.nixlore.dev> <394871.rc2107331079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394871#discussion_r2107366943
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kaminpar/package.nix b/pkgs/by-name/ka/kaminpar/package.nix
> @@ -0,0 +1,87 @@
> +{
> +  cmake,
> +  fetchFromGitHub,
> +  lib,

In short: lib,stdenv,fetchFromGitHub,cmake,numactl,mpi,tbb_2022_0,sparsehash,mpiCheckPhaseHook.

mpi is essentially a propagatedBuildInput, however, cmake need the mpicc/mpicxx/mpiexec exectable in PATH to be aware of the mpi library. That's why we need mpi in nativeBuildInputs when strictDeps = true.
