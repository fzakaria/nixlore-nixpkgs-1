From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] workflows/eval: split tag into compare and reviews jobs
Date: Fri, 30 May 2025 19:47:10 +0000
Message-ID: <411160.rc2116538787@nixpkgs.nixlore.dev>
In-Reply-To: <411160.r2882365434@nixpkgs.nixlore.dev>
References: <411160@nixpkgs.nixlore.dev> <411160.r2882365434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411160#discussion_r2116538787
X-GitHub-Login: MattSturgeon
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

Neat! So even when this wasn't triggered by `workflow_call` it'll still find the latest `eval.yml` job

At the cost of adding some complexity, would it be worth it to pass `run_id` as an optional `input` to the workflow, so that it doesn't need to be queried when this workflow _was_ triggered directly by `eval.yml`?

```yml
workflow_call:
  inputs:
    eval_id:
      type: number
      required: false
```

```js
const run_id = context.inputs.eval_id || (await ...).data.workflow_runs[0].id
```
