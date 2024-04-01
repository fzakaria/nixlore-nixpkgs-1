From: "gabyx" <gabyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: CUDA reformat with `nixfmt-rfc-style`
Date: Mon, 01 Apr 2024 18:08:02 +0000
Message-ID: <299578.rc1546661303@nixpkgs.nixlore.dev>
In-Reply-To: <299578.rc1546658749@nixpkgs.nixlore.dev>
References: <299578@nixpkgs.nixlore.dev> <299578.rc1546658749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299578#discussion_r1546661303
X-GitHub-Login: gabyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/check-nix-format.yml b/.github/workflows/check-nix-format.yml
> @@ -0,0 +1,50 @@
> [...]
> +          # Format paths related to the Nixpkgs CUDA ecosystem.
> +          NIX_FMT_PATHS_CUDA: |
> +            pkgs/development/cuda-modules
> +            pkgs/test/cuda
> +            pkgs/top-level/cuda-packages.nix
> +        # Iterate over all environment variables beginning with NIX_FMT_PATHS_.
> +        run: |
> +          for env_var in "${!NIX_FMT_PATHS_@}"; do

Basically we only run `nix run nixfmt#check main...PR-123` or something
