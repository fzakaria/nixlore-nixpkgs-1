From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.slurm: run an example from mpich
Date: Sat, 16 Dec 2023 01:45:56 +0000
Message-ID: <274578.rc1428637365@nixpkgs.nixlore.dev>
In-Reply-To: <274578.patch.ba729fb9d9eb@nixpkgs.nixlore.dev>
References: <274578@nixpkgs.nixlore.dev> <274578.patch.ba729fb9d9eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274578#discussion_r1428637365
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/slurm.nix b/nixos/tests/slurm.nix
> @@ -10,13 +10,43 @@ let
> [...]
> +      pname = "${mpich.pname}-cpi";
> +      inherit (mpich) version src;
> +
> +      cmakeListsTxt = ''
> +          cmake_minimum_required(VERSION 3.17)
> +          project(cpi LANGUAGES C)
> +          find_package(MPI REQUIRED)
> +          add_executable(cpi ./cpi.c)

https://github.com/pmodels/mpich/blob/main/examples/cpi.c
