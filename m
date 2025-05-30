From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] workflows/eval: split tag into compare and reviews jobs
Date: Fri, 30 May 2025 21:41:16 +0000
Message-ID: <411160.rc2116701934@nixpkgs.nixlore.dev>
In-Reply-To: <411160.rc2116538787@nixpkgs.nixlore.dev>
References: <411160@nixpkgs.nixlore.dev> <411160.rc2116538787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411160#discussion_r2116701934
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

I thought about this a bit, but in fact I'd like to have fewer moving pieces here. Undrafting happens way less frequently then regular activity and I would like to hit the same code path every time to catch regressions early.
