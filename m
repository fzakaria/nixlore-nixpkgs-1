From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflow/labels: switch to a scheduled trigger
Date: Sun, 15 Jun 2025 05:02:35 +0000
Message-ID: <416808.rc2147428677@nixpkgs.nixlore.dev>
In-Reply-To: <416808.patch.4d537009c6d2@nixpkgs.nixlore.dev>
References: <416808@nixpkgs.nixlore.dev> <416808.patch.4d537009c6d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416808#discussion_r2147428677
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/labels.yml b/.github/workflows/labels.yml
> @@ -31,57 +35,107 @@ jobs:
> [...]
> +                  exclude_pull_requests: true,
> +                  head_sha: pull_request.head.sha
> +                })).data.workflow_runs[0]?.id
> +
> +                // Newer PRs might not have run Eval to completion, yet. We will catch them on the
> +                // next run, no need to wait here.
> +                log('Last eval run', run_id)
> +                if (!run_id) return;

I don't really follow how next time we will catch PRs we've skipped over this time, because next time those PRs will be older than the cutoff (right?)

Does this relate to the workflow being triggered by a `workflow_call` from the `eval` run? Is that the scenario the comment is referencing?

I wonder if the comment could be more explicit about when/how we will pick up PRs that were skipped as "not ready yet"
