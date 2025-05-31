From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] workflows/check-cherry-picks: post review comments
Date: Sat, 31 May 2025 15:22:07 +0000
Message-ID: <412068.rc2117956134@nixpkgs.nixlore.dev>
In-Reply-To: <412068.rc2117953411@nixpkgs.nixlore.dev>
References: <412068@nixpkgs.nixlore.dev> <412068.rc2117953411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412068#discussion_r2117956134
X-GitHub-Login: wolfgangwalther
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

So.. I think we just don't really need pagination here. I didn't add it in the other cases, where I'm only interested in one returned item (even though the endpoint returns a list). That's when checking the target run and the artifacts in `reviewers.yml`, for example.

Each case has a different reason, why it never returns multiple items (of interest!). In this case: The `check-cherry-picks` workflow only has a single job, so this endpoint can never return more than one item (as long as we don't move it in a joint workflow with other jobs - in which case we'd have to filter for the name, too).

The reason I ended up with pagination here is... because this was the quickest way to test how it works. Will remove it again, it's only useful in the other cases.
