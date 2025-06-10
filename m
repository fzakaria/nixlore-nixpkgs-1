From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] workflows/labels: manage approval labels
Date: Tue, 10 Jun 2025 20:33:20 +0000
Message-ID: <415259.rc2138722755@nixpkgs.nixlore.dev>
In-Reply-To: <415259.patch.5f09e16f001a@nixpkgs.nixlore.dev>
References: <415259@nixpkgs.nixlore.dev> <415259.patch.5f09e16f001a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415259#discussion_r2138722755
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/labels.yml b/.github/workflows/labels.yml
> @@ -23,8 +32,113 @@ jobs:
> [...]
> +          script: |
> +            const run_id = (await github.rest.actions.listWorkflowRuns({
> +              owner: context.repo.owner,
> +              repo: context.repo.repo,
> +              workflow_id: 'eval.yml',
> +              event: 'pull_request_target',
> +              head_sha: context.payload.pull_request?.head.sha ?? context.payload.workflow_run.head_sha
> +            })).data.workflow_runs[0]?.id

Is this `data.workflow_runs[0]` going to miss out on runs because they got cancelled?

Sorry that I'm using you like a learning machine instead of doing the experimentation myself. This is a crazy-complicated system!
