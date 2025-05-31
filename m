From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] workflows/check-cherry-picks: post review comments
Date: Sat, 31 May 2025 15:16:36 +0000
Message-ID: <412068.rc2117953411@nixpkgs.nixlore.dev>
In-Reply-To: <412068.patch.856792f93ef4@nixpkgs.nixlore.dev>
References: <412068@nixpkgs.nixlore.dev> <412068.patch.856792f93ef4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412068#discussion_r2117953411
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/check-cherry-picks.yml b/.github/workflows/check-cherry-picks.yml
> @@ -24,8 +25,105 @@ jobs:
> [...]
> +          script: |
> +            const { readFile, writeFile } = require('node:fs/promises')
> +
> +            const job_url = (await github.paginate(github.rest.actions.listJobsForWorkflowRun, {
> +              owner: context.repo.owner,
> +              repo: context.repo.repo,
> +              run_id: context.runId
> +            }))[0].html_url + '?pr=' + context.payload.pull_request.number

Because this might return multiple things, is mapping over it to make an array the better choice instead of `[0]`?

It _should_ return one thing, I think. Or if it returns multiple things, they've all got the same `html_url`.
