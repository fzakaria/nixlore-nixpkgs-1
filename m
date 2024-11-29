From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use GHA eval to assign rebuild labels
Date: Fri, 29 Nov 2024 12:55:05 +0000
Message-ID: <359704.rc1863487877@nixpkgs.nixlore.dev>
In-Reply-To: <359704.rc1862914502@nixpkgs.nixlore.dev>
References: <359704@nixpkgs.nixlore.dev> <359704.rc1862914502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359704#discussion_r1863487877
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

getting the added and removed paths are similar one liners.
```
comm -13 <(awk '{ print $1 }' ./result-old/paths|sort ) <(awk '{print $1 }' ./result-new/paths|sort )  > added
comm -23 <(awk '{ print $1 }' ./result-old/paths|sort ) <(awk '{print $1 }' ./result-new/paths|sort )  > removed
```
and the paths are already split up as one arch/OS per file from what I can tell and only merged when the json file is generated so getting per arch/OS data seems as easy as putting the 3 one-liners in a for-each loop to process the 4 systems.
