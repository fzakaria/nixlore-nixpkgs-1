From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mpich: optional pmix support
Date: Mon, 18 Dec 2023 16:09:26 +0000
Message-ID: <274804.rc1430357681@nixpkgs.nixlore.dev>
In-Reply-To: <274804.rc1430142875@nixpkgs.nixlore.dev>
References: <274804@nixpkgs.nixlore.dev> <274804.rc1430142875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274804#discussion_r1430357681
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mpich/default.nix b/pkgs/development/libraries/mpich/default.nix
> @@ -5,6 +5,8 @@
>  , ch4backend
>  # Process manager to build
>  , withPm ? "hydra:gforker"
> +, pmix
> +, pmixSupport ? true

Thanks, I had no idea! Is my understanding correct that `--with-pm` takes a colon-separated list? Is "gforker" a sane default, the upstream readme mentions that it's there for debugging purposes?

I see they also mention that their "hydra" PM can be used with SLURM. I suppose that means invoking their `mpiexec` with some special arguments, rather than using `srun` directly? How would I test it in `nixosTests.slurm`?
