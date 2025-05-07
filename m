From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages: name and consolidate use of fixups pattern
Date: Wed, 07 May 2025 20:19:59 +0000
Message-ID: <404973.rc2078432366@nixpkgs.nixlore.dev>
In-Reply-To: <404973.rc2078374984@nixpkgs.nixlore.dev>
References: <404973@nixpkgs.nixlore.dev> <404973.rc2078374984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404973#discussion_r2078432366
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/fixups/cuda/cuda_nvcc.nix b/pkgs/development/cuda-modules/fixups/cuda/cuda_nvcc.nix
> @@ -0,0 +1,77 @@
> [...]
> +    '';
> +
> +  # NOTE(@connorbaker):
> +  # Though it might seem odd or counter-intuitive to add the setup hook to `propagatedBuildInputs` instead of
> +  # `propagatedNativeBuildInputs`, it is necessary! If you move the setup hook from `propagatedBuildInputs` to
> +  # `propagatedNativeBuildInputs`, it stops being propagated to downstream packages during their build because
> +  # setup hooks in `propagatedNativeBuildInputs` are not designed to affect the runtime or build environment of
> +  # dependencies; they are only meant to affect the build environment of the package that directly includes them.

I meant this (erroneous) notice: https://github.com/NixOS/nixpkgs/blob/251d3166c5b706eb33b985da6332fa6dfd5e43a3/pkgs/development/compilers/cudatoolkit/redist/overrides.nix#L37-L48
