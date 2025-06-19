From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] workflows/pr: preparation for required status checks
Date: Thu, 19 Jun 2025 10:52:58 +0000
Message-ID: <417957.rc2156717529@nixpkgs.nixlore.dev>
In-Reply-To: <417957.patch.caf4ced10048@nixpkgs.nixlore.dev>
References: <417957@nixpkgs.nixlore.dev> <417957.patch.caf4ced10048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417957#discussion_r2156717529
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/pr.yml b/.github/workflows/pr.yml
> @@ -27,21 +48,68 @@ jobs:
> [...]
>      uses: ./.github/workflows/build.yml
>      secrets:
>        CACHIX_AUTH_TOKEN: ${{ secrets.CACHIX_AUTH_TOKEN }}
> +    with:
> +      mergedSha: ${{ needs.prepare.outputs.mergedSha }}
> +
> +  # This job's only purpose is to serve as a target for the "Required Status Checks" branch
> +  # protection rule. It depends on all the jobs that are required to pass. If all tests pass, it

In documentation, GitHub use "branch protection" to refer to the _old_ way of protecting branches, while "rulesets" is used for the _new_ way.

Do we want to match that terminology? Or are we using "branch protection" as a more generic term that encompasses _both_ "GitHub Branch Protection" and "GitHub Rulesets"?

Here, we could side-step the question:
```suggestion
  # This job's only purpose is to serve as a target for "Required Status Checks".
  # It depends on all the jobs that are required to pass. If all tests pass, it
```

Although, IIRC it is only rulesets that allow specifying specific checks, while branch protection was a blanket _all or nothing_ "require status checks"? I could be misremembering here, though.
