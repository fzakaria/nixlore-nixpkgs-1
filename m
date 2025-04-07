From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci: add zizmor check and configuration
Date: Mon, 07 Apr 2025 18:30:55 +0000
Message-ID: <396451.rc2031786387@nixpkgs.nixlore.dev>
In-Reply-To: <396451.r2747689930@nixpkgs.nixlore.dev>
References: <396451@nixpkgs.nixlore.dev> <396451.r2747689930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396451#discussion_r2031786387
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/zizmor.yml b/.github/workflows/zizmor.yml
> @@ -0,0 +1,35 @@
> [...]
> +        uses: cachix/install-nix-action@d1ca217b388ee87b2507a9a93bf01368bde7cec2 # v31.1.0
> +
> +      - name: Run zizmor 🌈
> +        run: |
> +          nix-build ci -A pkgs.zizmor
> +          ./result/bin/zizmor --format sarif . > results.sarif
> +        env:
> +          GH_TOKEN: ${{ secrets.GITHUB_TOKEN }}

(blocking)

So, in this workflow we are using `pull_request` which runs in the scope of the PR.

This means, we are checking out the PR's branch - and then run something from it. Yes, we pinned it - but the pin is part of the same checkout! So it can just be changed to something else entirely.

We don't use `pull_request` anywhere else - for good reason. In fact, we would consider `pull_request` "dangerous", and not `pull_request_target`.

So, we should do here as everywhere else:
- Trigger on `pull_request_target`.
- Checkout both the merge-commit and the target commit.
- Run the tool from the target commit, but inside the merge-commit's checkout.
