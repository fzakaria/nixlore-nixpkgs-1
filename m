From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ci: add keep-sorted workflow; format and sort top-level/python-packages.nix
Date: Wed, 19 Mar 2025 09:45:58 +0000
Message-ID: <391087.rc2002907266@nixpkgs.nixlore.dev>
In-Reply-To: <391087.rc2002092014@nixpkgs.nixlore.dev>
References: <391087@nixpkgs.nixlore.dev> <391087.rc2002092014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391087#discussion_r2002907266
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

I split it up, hope it's clearer now.
