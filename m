From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/labels: label stale issues
Date: Wed, 25 Jun 2025 14:15:19 +0000
Message-ID: <419878.rc2166836704@nixpkgs.nixlore.dev>
In-Reply-To: <419878.rc2166796501@nixpkgs.nixlore.dev>
References: <419878@nixpkgs.nixlore.dev> <419878.rc2166796501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419878#discussion_r2166836704
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/labels.yml b/.github/workflows/labels.yml
> @@ -130,88 +130,129 @@ jobs:
> [...]
> -                  head_sha: pull_request.head.sha
> -                })).data.workflow_runs[0]?.id ??
> -                  // TODO: Remove this after 2025-09-17, at which point all eval.yml artifacts will have expired.
> -                  (await github.rest.actions.listWorkflowRuns({
> +                if (!item.pull_request) {
> +                  stats.issues++
> +                } else {
> +                  stats.prs++

I thought about that kind of extraction, too. I would need to duplicate the `log` function, I guess. Or pass it down into the second function as well. Might not be too bad, I'll try.
