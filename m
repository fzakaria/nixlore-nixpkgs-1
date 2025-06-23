From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/labels: run with app token & much higher rate limit
Date: Mon, 23 Jun 2025 11:21:37 +0000
Message-ID: <419188.rc2161364189@nixpkgs.nixlore.dev>
In-Reply-To: <419188.rc2161038590@nixpkgs.nixlore.dev>
References: <419188@nixpkgs.nixlore.dev> <419188.rc2161038590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419188#discussion_r2161364189
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/labels.yml b/.github/workflows/labels.yml
> @@ -64,6 +79,21 @@ jobs:
> [...]
> +            // the limit, the others will not use more requests.
> +            // For manual runs, we go up as high as 10k, which should allow multiple days of backfilling over a few hours.
> +            const reservoir = context.eventName == 'workflow_dispatch' ? 10000 : 500
> +
> +            // As a safe-guard, we check the remaining requests. We'll always want to keep a very conservative number of
> +            // 1000 requests free for regular operation of other jobs. Running in the context of a pull request is
> +            // always allowed, we don't expect many requests anyway.
> +            const { remaining } = (await github.rest.rateLimit.get()).data.resources.core

> Did we print the rate_limit JSON earlier? Could we save that to GITHUB_OUTPUT or GITHUB_ENV and reuse it here?

I tested the new approach, which queries `/rate_limit` repeatedly anyway. So this doesn't really apply anymore.
