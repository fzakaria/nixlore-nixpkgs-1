From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflow/labels: switch to a scheduled trigger
Date: Sun, 15 Jun 2025 08:48:37 +0000
Message-ID: <416808.rc2147495421@nixpkgs.nixlore.dev>
In-Reply-To: <416808.rc2147428677@nixpkgs.nixlore.dev>
References: <416808@nixpkgs.nixlore.dev> <416808.rc2147428677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416808#discussion_r2147495421
X-GitHub-Login: wolfgangwalther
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

> Does this relate to the workflow being triggered by a `workflow_call` from the `eval` run? Is that the scenario the comment is referencing?

Yes, you're right. The comment is very unclear, this is exactly why it's fine to skip here.
