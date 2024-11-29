From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use GHA eval to assign rebuild labels
Date: Fri, 29 Nov 2024 06:43:36 +0000
Message-ID: <359704.rc1863026941@nixpkgs.nixlore.dev>
In-Reply-To: <359704.rc1862885586@nixpkgs.nixlore.dev>
References: <359704@nixpkgs.nixlore.dev> <359704.rc1862885586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359704#discussion_r1863026941
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
> @@ -124,18 +153,93 @@ jobs:
> [...]
> +        if: steps.baseRunId.outputs.baseRunId
> +        run: |
> +          nix-build nixpkgs/ci -A eval.compare \
> +            --arg beforeResultDir ./baseResult \
> +            --arg afterResultDir ./prResult \
> +            -o comparison
> +
> +          # TODO: Request reviews from maintainers for packages whose files are modified in the PR

We already have a code owners mechanism. This is distinct and depends on meta.maintainers of the packages changed.
