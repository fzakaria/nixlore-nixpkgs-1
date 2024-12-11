From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP]: turn eval and nixpkgs-vet into reusable workflow
Date: Wed, 11 Dec 2024 11:46:55 +0000
Message-ID: <362471.rc1880017875@nixpkgs.nixlore.dev>
In-Reply-To: <362471.patch.7fdb7ed7f733@nixpkgs.nixlore.dev>
References: <362471@nixpkgs.nixlore.dev> <362471.patch.7fdb7ed7f733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362471#discussion_r1880017875
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/ci-main.yml b/.github/workflows/ci-main.yml
> @@ -0,0 +1,37 @@
> [...]
> +    uses: ./.github/workflows/nixpkgs-vet.yml
> +    needs: get-merge-commit
> +    with:
> +      mergedSha: ${{ needs.get-merge-commit.outputs.mergedSha }}
> +  eval:
> +    uses: ./.github/workflows/eval.yml
> +    needs: get-merge-commit
> +    if: |

```suggestion
    if: >
```

I hope it's not this, but it's the only thing I can think of right now. This will convert all newlines to spaces (see https://yaml-multiline.info/)
