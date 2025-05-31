From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] workflows/check-cherry-picks: post review comments
Date: Sat, 31 May 2025 14:18:45 +0000
Message-ID: <412068.rc2117893008@nixpkgs.nixlore.dev>
In-Reply-To: <412068.rc2117824318@nixpkgs.nixlore.dev>
References: <412068@nixpkgs.nixlore.dev> <412068.rc2117824318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412068#discussion_r2117893008
X-GitHub-Login: philiptaron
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

Ugh, that's really quite irritating. It looks based on reading https://docs.github.com/en/rest/using-the-rest-api/using-pagination-in-the-rest-api?apiVersion=2022-11-28 that the loop is seeing if there's a link, then making another request with the current request's linked rel="next". 

No idea how that shows up in octokit.js. There's also the page parameter, which seems like it might be relevant.
