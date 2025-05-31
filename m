From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] workflows/check-cherry-picks: post review comments
Date: Sat, 31 May 2025 13:12:45 +0000
Message-ID: <412068.rc2117824318@nixpkgs.nixlore.dev>
In-Reply-To: <412068.patch.856792f93ef4@nixpkgs.nixlore.dev>
References: <412068@nixpkgs.nixlore.dev> <412068.patch.856792f93ef4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412068#discussion_r2117824318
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

My assumption here is that the pagination is handled inside of `listReviews`, rather than being exposed as part of the user API surface.
