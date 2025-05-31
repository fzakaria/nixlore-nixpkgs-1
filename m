From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] workflows/check-cherry-picks: post review comments
Date: Sat, 31 May 2025 13:35:03 +0000
Message-ID: <412068.rc2117852923@nixpkgs.nixlore.dev>
In-Reply-To: <412068.rc2117824318@nixpkgs.nixlore.dev>
References: <412068@nixpkgs.nixlore.dev> <412068.rc2117824318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412068#discussion_r2117852923
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/check-cherry-picks.yml b/.github/workflows/check-cherry-picks.yml
> @@ -24,8 +25,98 @@ jobs:
> [...]
> +            const { readFile } = require('node:fs/promises')
> +            const body = await readFile('review.md', 'utf-8')
> +
> +            const pendingReview = (await github.rest.pulls.listReviews({
> +              owner: context.repo.owner,
> +              repo: context.repo.repo,
> +              pull_number: context.payload.pull_request.number,
> +              per_page: 100

I think it's actually not, maybe I should leave a comment. The default is 20, IIRC, so I upped that to 100 (the max) - and my assumption is, that we will never have to deal with more than 100 reviews for a PR, so I left the pagination part out.
