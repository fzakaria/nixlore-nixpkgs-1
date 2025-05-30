From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] workflows/eval: split tag into compare and reviews jobs
Date: Fri, 30 May 2025 21:45:45 +0000
Message-ID: <411160.rc2116705390@nixpkgs.nixlore.dev>
In-Reply-To: <411160.rc2116538787@nixpkgs.nixlore.dev>
References: <411160@nixpkgs.nixlore.dev> <411160.rc2116538787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411160#discussion_r2116705390
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/reviews.yml b/.github/workflows/reviews.yml
> @@ -0,0 +1,92 @@
> [...]
> +          script: |
> +            const run_id = (await github.rest.actions.listWorkflowRuns({
> +              owner: context.repo.owner,
> +              repo: context.repo.repo,
> +              workflow_id: 'eval.yml',
> +              event: context.eventName,
> +              head_sha: context.payload.pull_request.head.sha
> +            })).data.workflow_runs[0].id

This is especially relevant, because the `workflow_id: eval.yml` hardcodes the filename of the eval workflow - and this will only be tested directly in a PR when triggered via `pull_request` and not via ready_for_review, which only uses `pull_request_target`. So a rename without changing it in the request would go unnoticed with the "pass run id via workflow input" approach.
