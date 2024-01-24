From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] {mpich,openmpi}: optionally link against slurm's libpmi2
Date: Wed, 24 Jan 2024 16:53:01 +0000
Message-ID: <283071.rc1465256645@nixpkgs.nixlore.dev>
In-Reply-To: <283071.rc1465249947@nixpkgs.nixlore.dev>
References: <283071@nixpkgs.nixlore.dev> <283071.rc1465249947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283071#discussion_r1465256645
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

Alternatively, there's also a `--with-pmi`, which could also take `"slurm"`. On one hand, mirroring the upstream configuration options is a sane default. OTOH, upstream seems to maintain a variety of options that do the same or related things and potentially conflict with each other. We should expose the bare minimum that we can truly guarantee to work, plus a way to disable all of our heuristics and do the ad hoc job in an override

https://github.com/pmodels/mpich/blob/c2f04da1b3371b0e85c77761649adfa30a0f5269/configure.ac#L1524-L1527
