From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] {mpich,openmpi}: optionally link against slurm's libpmi2
Date: Tue, 23 Jan 2024 15:42:17 +0000
Message-ID: <283071.rc1463489431@nixpkgs.nixlore.dev>
In-Reply-To: <283071.patch.0a06b6d7084b@nixpkgs.nixlore.dev>
References: <283071@nixpkgs.nixlore.dev> <283071.patch.0a06b6d7084b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283071#discussion_r1463489431
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mpich/tests/default.nix b/pkgs/development/libraries/mpich/tests/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  nativeBuildInputs = [ cmake ];
> +  buildInputs = [ mpi ];
> +
> +  passthru = {
> +    inherit mpi;
> +  };
> +
> +  meta.mainProgram = "cpi";

Please add and change the description here. This helps to tell what the test is good for.
