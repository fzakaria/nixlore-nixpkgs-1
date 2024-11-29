From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use GHA eval to assign rebuild labels
Date: Fri, 29 Nov 2024 04:05:55 +0000
Message-ID: <359704.rc1862914502@nixpkgs.nixlore.dev>
In-Reply-To: <359704.patch.af1aa40e7332@nixpkgs.nixlore.dev>
References: <359704@nixpkgs.nixlore.dev> <359704.patch.af1aa40e7332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359704#discussion_r1862914502
X-GitHub-Login: paparodeo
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

rather than doing the comparison with the json output  with jq  which seems to involve a bunch of processing, using the intermediate outputs seem like the number of rebuilds can be done in a one-liner with a combination of comm, awk, sort, and wc.
```
comm -13 <(awk '{ print $2 }' ./result-old/paths|sort -u) <(awk '{print $2 }' ./result-new/paths|sort -u) | wc -l
```
