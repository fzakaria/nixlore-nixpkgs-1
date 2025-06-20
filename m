From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] workflows/pr: preparation for required status checks
Date: Fri, 20 Jun 2025 09:01:22 +0000
Message-ID: <417957.rc2158411151@nixpkgs.nixlore.dev>
In-Reply-To: <417957.rc2156726299@nixpkgs.nixlore.dev>
References: <417957@nixpkgs.nixlore.dev> <417957.rc2156726299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417957#discussion_r2158411151
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/push.yml b/.github/workflows/push.yml
> @@ -18,12 +18,32 @@ on:
> [...]
> +        with:
> +          sparse-checkout: |
> +            ci/supportedSystems.json
> +
> +      - name: Load supported systems
> +        id: systems
> +        run: |
> +          echo "systems=$(jq -c <ci/supportedSystems.json)" >> "$GITHUB_OUTPUT"

> The problem with _local_ actions is... they need a _checkout_ before!

In the other usage, you're already checking out `.github/actions`, so that could be common to both. But I assume what you're saying is that _here_ you'd be checking out a potentially untrusted `.github/actions` revision?
