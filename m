From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci: add Nixpkgs lib-tests workflow
Date: Tue, 03 Dec 2024 15:39:43 +0000
Message-ID: <361447.rc1867961291@nixpkgs.nixlore.dev>
In-Reply-To: <361447.patch.6da0724cf33c@nixpkgs.nixlore.dev>
References: <361447@nixpkgs.nixlore.dev> <361447.patch.6da0724cf33c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361447#discussion_r1867961291
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/eval-lib-tests.yml b/.github/workflows/eval-lib-tests.yml
> @@ -0,0 +1,25 @@
> [...]
> +    name: nixpkgs-lib-tests
> +    runs-on: ubuntu-latest
> +    steps:
> +      - uses: actions/checkout@11bd71901bbe5b1630ceea73d27597364c9af683 # v4.2.2
> +        with:
> +          # pull_request_target checks out the base branch by default
> +          ref: refs/pull/${{ github.event.pull_request.number }}/merge
> +      - uses: cachix/install-nix-action@08dcb3a5e62fa31e2da3d490afc4176ef55ecd72 # v30

```suggestion
      - uses: cachix/install-nix-action@08dcb3a5e62fa31e2da3d490afc4176ef55ecd72 # v30
        if: env.mergedSha
```
