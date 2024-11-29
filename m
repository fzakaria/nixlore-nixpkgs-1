From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use GHA eval to assign rebuild labels
Date: Fri, 29 Nov 2024 13:05:14 +0000
Message-ID: <359704.rc1863499772@nixpkgs.nixlore.dev>
In-Reply-To: <359704.rc1862914502@nixpkgs.nixlore.dev>
References: <359704@nixpkgs.nixlore.dev> <359704.rc1862914502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359704#discussion_r1863499772
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
> @@ -124,18 +153,93 @@ jobs:
> [...]
> +          path: baseResult
> +          github-token: ${{ github.token }}
> +          run-id: ${{ steps.baseRunId.outputs.baseRunId }}
> +
> +      - name: Compare against the base branch
> +        if: steps.baseRunId.outputs.baseRunId
> +        run: |
> +          nix-build nixpkgs/ci -A eval.compare \

Thanks, though I'd rather not spend more time on this when the current code works already. Those who'd like to can always simplify it in the future.
