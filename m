From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: CUDA reformat with `nixfmt-rfc-style`
Date: Mon, 01 Apr 2024 18:11:15 +0000
Message-ID: <299578.rc1546664086@nixpkgs.nixlore.dev>
In-Reply-To: <299578.rc1546658749@nixpkgs.nixlore.dev>
References: <299578@nixpkgs.nixlore.dev> <299578.rc1546658749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299578#discussion_r1546664086
X-GitHub-Login: ConnorBaker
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

That would be great functionality to have (I advocated for a GitHub action which does exactly that, maintained by the community), but I think it's outside the scope of this PR -- I want the files I'm working with most waking moments of my life to be formatted.

To be clear, I do think we should have a utility which allows people to do that, but that gets much closer to what `pre-commit` and friends do. I don't want this PR to turn into an RFC proposing such a workflow, which is why I'm content with a simple bash `for` loop.

Does that make sense @gabyx?
