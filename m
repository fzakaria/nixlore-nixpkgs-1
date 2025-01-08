From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/periodic-merges: use nix-backport app's token when merging
Date: Wed, 08 Jan 2025 07:12:10 +0000
Message-ID: <372041.rc1906578384@nixpkgs.nixlore.dev>
In-Reply-To: <372041.patch.e89759dca10e@nixpkgs.nixlore.dev>
References: <372041@nixpkgs.nixlore.dev> <372041.patch.e89759dca10e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372041#discussion_r1906578384
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/periodic-merge-24h.yml b/.github/workflows/periodic-merge-24h.yml
> @@ -39,20 +36,31 @@ jobs:
> [...]
> +      - uses: actions/create-github-app-token@c1a285145b9d317df6ced56c09f525b5c2b6f755 # v1.11.1
> +        id: app-token
> +        with:
> +          app-id: ${{ vars.BACKPORT_APP_ID }}
> +          private-key: ${{ secrets.BACKPORT_PRIVATE_KEY }}
>        - uses: actions/checkout@11bd71901bbe5b1630ceea73d27597364c9af683 # v4.2.2
> +        with:
> +          token: ${{ steps.app-token.outputs.token }}

I don't think this we need this special token for checkout, which should work without.
