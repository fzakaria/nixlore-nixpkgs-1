From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ci: add keep-sorted workflow; format and sort top-level/python-packages.nix
Date: Tue, 18 Mar 2025 22:24:09 +0000
Message-ID: <391087.rc2002110807@nixpkgs.nixlore.dev>
In-Reply-To: <391087.rc2002092014@nixpkgs.nixlore.dev>
References: <391087@nixpkgs.nixlore.dev> <391087.rc2002092014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391087#discussion_r2002110807
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/keep-sorted.yml b/.github/workflows/keep-sorted.yml
> @@ -0,0 +1,41 @@
> [...]
> +          nix_path: nixpkgs=${{ env.url }}
> +
> +      - name: Install keep-sorted
> +        run: "nix-env -f '<nixpkgs>' -iAP keep-sorted"
> +
> +      - name: Check that Nix files are sorted
> +        run: |
> +          git ls-files | xargs keep-sorted --mode lint

It runs on **all files**, no only all nix files. ;) keep-sorted is language agnostic and sort anything. The keep-sorted run itself currently takes 2s on all files in nixpkgs, so I didn't see a reason to make this more complicated as needed.
