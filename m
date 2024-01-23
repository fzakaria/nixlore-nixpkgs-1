From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] {mpich,openmpi}: optionally link against slurm's libpmi2
Date: Tue, 23 Jan 2024 17:50:01 +0000
Message-ID: <283071.rc1463714237@nixpkgs.nixlore.dev>
In-Reply-To: <283071.rc1463535732@nixpkgs.nixlore.dev>
References: <283071@nixpkgs.nixlore.dev> <283071.rc1463535732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283071#discussion_r1463714237
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mpich/default.nix b/pkgs/development/libraries/mpich/default.nix
> @@ -29,21 +42,38 @@ stdenv.mkDerivation  rec {
> [...]
> +    [
> +      perl
> +      openssh
> +      hwloc
> +    ]
> +    ++ lib.optionals withSlurm [
> +      (lib.getLib slurm)
> +      (lib.getDev slurm)

Alack, it's not. Autoconf fails to infer the lib's location from `.dev`
