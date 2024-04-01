From: "gabyx" <gabyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: CUDA reformat with `nixfmt-rfc-style`
Date: Mon, 01 Apr 2024 20:14:06 +0000
Message-ID: <299578.rc1546800797@nixpkgs.nixlore.dev>
In-Reply-To: <299578.rc1546658749@nixpkgs.nixlore.dev>
References: <299578@nixpkgs.nixlore.dev> <299578.rc1546658749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299578#discussion_r1546800797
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

Jeah sure, this `diffing` thing is only a CI issue, I would not go into `pre-commits`, they serve another matter, despite beeeing overlapping.

Since this is nixpkgs, the best would be at the end to have with the efforts @infinisil did, a tool which people can just run inside nixpkgs. e.g. `nix run .#format main...mybranch` or `nix shell .#ci-format --command tools/format-all.sh main...mybranch`. And as a bonus that will straight run inside CI  :).

@ConnorBaker : I am totally with you, formatting and having CI/Tooling working for such a big OSS project should be key and nobody wants to fight with stupidities as whitespace changes... (-> blame the tool, not the people) =)
