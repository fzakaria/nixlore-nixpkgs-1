From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ci: add keep-sorted workflow; format and sort top-level/python-packages.nix
Date: Tue, 18 Mar 2025 22:02:01 +0000
Message-ID: <391087.rc2002092014@nixpkgs.nixlore.dev>
In-Reply-To: <391087.patch.60b30dd3164e@nixpkgs.nixlore.dev>
References: <391087@nixpkgs.nixlore.dev> <391087.patch.60b30dd3164e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391087#discussion_r2002092014
X-GitHub-Login: wolfgangwalther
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

Will this run on **all** nix files? Is that *really* what we want?
