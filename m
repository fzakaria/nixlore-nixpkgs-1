From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use GHA eval to assign rebuild labels
Date: Fri, 29 Nov 2024 12:04:21 +0000
Message-ID: <359704.rc1863424874@nixpkgs.nixlore.dev>
In-Reply-To: <359704.rc1862914502@nixpkgs.nixlore.dev>
References: <359704@nixpkgs.nixlore.dev> <359704.rc1862914502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359704#discussion_r1863424874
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

The jq script does a bunch more though: It also determines removed and added packages, it splits the platform from the attribute paths and up by kernel (linux/darwin) and turns it into appropriate labels. It can also be extended to support platform-specific labels. Though I admit it's a bit obscure, we could consider using Nix instead in the future.
