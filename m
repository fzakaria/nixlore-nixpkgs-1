From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci: init get-merge-commit workflow
Date: Wed, 04 Dec 2024 18:43:38 +0000
Message-ID: <361494.rc1870101393@nixpkgs.nixlore.dev>
In-Reply-To: <361494.rc1869949503@nixpkgs.nixlore.dev>
References: <361494@nixpkgs.nixlore.dev> <361494.rc1869949503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361494#discussion_r1870101393
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/actions/get-merge-commit/action.yml b/.github/actions/get-merge-commit/action.yml
> @@ -0,0 +1,35 @@
> [...]
> +
> +outputs:
> +  mergedSha:
> +    description: "The merge commit SHA"
> +    value: ${{ steps.merged-sha-generator.outputs.mergedSha }}
> +
> +runs:
> +  using: "composite"

@JohnRTitor I believe the error is accurate, the repo needs to be checked out before a local workflow can be used. So this part can't be reused and needs to be duplicated:
```yaml
    - uses: actions/checkout@11bd71901bbe5b1630ceea73d27597364c9af683 # v4.2.2
      with:
        path: base
        sparse-checkout: ci
```
