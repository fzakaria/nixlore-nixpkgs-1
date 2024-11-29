From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use GHA eval to assign rebuild labels
Date: Fri, 29 Nov 2024 10:17:44 +0000
Message-ID: <359704.rc1863291840@nixpkgs.nixlore.dev>
In-Reply-To: <359704.rc1862914502@nixpkgs.nixlore.dev>
References: <359704@nixpkgs.nixlore.dev> <359704.rc1862914502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359704#discussion_r1863291840
X-GitHub-Login: Mic92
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

Can be improved in a later pull request, I would say. Would be cool to have rebuild labels earlier than later. Nix might be also a language appropriate here because this is what the nix community can read.
