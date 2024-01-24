From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] {mpich,openmpi}: optionally link against slurm's libpmi2
Date: Wed, 24 Jan 2024 16:54:54 +0000
Message-ID: <283071.rc1465260566@nixpkgs.nixlore.dev>
In-Reply-To: <283071.rc1465249947@nixpkgs.nixlore.dev>
References: <283071@nixpkgs.nixlore.dev> <283071.rc1465249947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283071#discussion_r1465260566
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mpich/default.nix b/pkgs/development/libraries/mpich/default.nix
> @@ -1,16 +1,29 @@
> [...]
> +    "hydra"
> +    "gforker"
> +  ],
> +  pmix,
> +  # PMIX support is likely incompatible with process managers (`--with-pm`)
> +  # https://github.com/NixOS/nixpkgs/pull/274804#discussion_r1432601476
> +  pmixSupport ? false,
> +  withPmilib ? "slurm",

<del>Notably, when we pass both `pmix` and `slurm.lib` to `buildInputs` there are two paths that provide `libpmi2.so`</del> no there aren't
