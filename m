From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] workflows/labels: various fixes
Date: Fri, 20 Jun 2025 20:09:38 +0000
Message-ID: <418504.rc2159604413@nixpkgs.nixlore.dev>
In-Reply-To: <418504.patch.d00d3190d6ae@nixpkgs.nixlore.dev>
References: <418504@nixpkgs.nixlore.dev> <418504.patch.d00d3190d6ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418504#discussion_r2159604413
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/labels.yml b/.github/workflows/labels.yml
> @@ -152,7 +152,16 @@ jobs:
>                      status: prEventCondition ? 'in_progress' : 'success',
>                      exclude_pull_requests: true,
>                      head_sha: pull_request.head.sha
> -                  })).data.workflow_runs[0]?.id
> +                  })).data.workflow_runs[0]?.id ??
> +                    (await github.rest.actions.listWorkflowRuns({
> +                      ...context.repo,
> +                      // In older PRs, we need eval.yml instead of pr.yml.

Should this entire fallback expression have a "TODO: remove after ..." comment?
