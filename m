From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/labels: run with app token & much higher rate limit
Date: Mon, 23 Jun 2025 22:09:32 +0000
Message-ID: <419188.rc2162607061@nixpkgs.nixlore.dev>
In-Reply-To: <419188.rc2161022485@nixpkgs.nixlore.dev>
References: <419188@nixpkgs.nixlore.dev> <419188.rc2161022485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419188#discussion_r2162607061
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/labels.yml b/.github/workflows/labels.yml
> @@ -40,16 +45,26 @@ jobs:
> [...]
> +      # Use a GitHub App, because it has much higher rate limits: 12,500 instead of 5,000 req / hour.
> +      - uses: actions/create-github-app-token@df432ceedc7162793a195dd1713ff69aefc7379e # v2.0.6
> +        if: vars.NIXPKGS_CI_APP_ID
> +        id: app-token
> +        with:
> +          app-id: ${{ vars.NIXPKGS_CI_APP_ID }}
> +          private-key: ${{ secrets.NIXPKGS_CI_APP_PRIVATE_KEY }}
> +          permission-pull-requests: write

That said, maybe we should be explicit about this in a comment?

Either update the existing comment on the `GITHUB_TOKEN` permissions to mention it is mostly useful on forks, or add a comment to the app-token permissions saying why it isn't needed and/or that the app currently doesn't support it.
