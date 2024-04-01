From: "gabyx" <gabyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: CUDA reformat with `nixfmt-rfc-style`
Date: Mon, 01 Apr 2024 18:05:44 +0000
Message-ID: <299578.rc1546658749@nixpkgs.nixlore.dev>
In-Reply-To: <299578.patch.d94495d5bccd@nixpkgs.nixlore.dev>
References: <299578@nixpkgs.nixlore.dev> <299578.patch.d94495d5bccd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299578#discussion_r1546658749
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

@ConnorBaker: Sorry if I am mistaken, but looking at this, I was think the following:
Why do we not make a nix-shell or `nix-build` (or implement it in nixfmt) out of this, which has the following
- Format the files changed given a Git input to `git diff`, (bruteforce running on the repo)
- On `--check` given report if changes happened. Should run isolated in `/tmp` or so, because it does not alter files...

Is that the idea to implement this in `nixfmt`?
