From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci: init get-merge-commit workflow
Date: Wed, 04 Dec 2024 19:16:03 +0000
Message-ID: <361494.rc1870151271@nixpkgs.nixlore.dev>
In-Reply-To: <361494.patch.b5a6aeb5df0e@nixpkgs.nixlore.dev>
References: <361494@nixpkgs.nixlore.dev> <361494.patch.b5a6aeb5df0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361494#discussion_r1870151271
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/get-merge-commit.yml b/.github/workflows/get-merge-commit.yml
> @@ -0,0 +1,40 @@
> [...]
> +    - uses: actions/checkout@11bd71901bbe5b1630ceea73d27597364c9af683 # v4.2.2
> +      with:
> +        path: base
> +        sparse-checkout: ci
> +    - name: Check if the PR can be merged and get the test merge commit
> +      id: merged
> +      env:
> +        GH_TOKEN: ${{ github.token }}

Security concern: There's no `permissions` specified here, so this might use a default token with a lot of permissions and not the one from the parent workflow with little permissions. Should definitely specify `permissions` here to limit it to only what's necessary (which requires figuring out which one this uses). See also https://docs.github.com/en/actions/sharing-automations/reusing-workflows#using-inputs-and-secrets-in-a-reusable-workflow
