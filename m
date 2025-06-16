From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflow/labels: switch to a scheduled trigger
Date: Mon, 16 Jun 2025 07:41:02 +0000
Message-ID: <416808.rc2149255890@nixpkgs.nixlore.dev>
In-Reply-To: <416808.rc2147427232@nixpkgs.nixlore.dev>
References: <416808@nixpkgs.nixlore.dev> <416808.rc2147427232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416808#discussion_r2149255890
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/labels.yml b/.github/workflows/labels.yml
> @@ -31,57 +35,107 @@ jobs:
> [...]
> +              if (updatedWithin) return new Date().getTime() - updatedWithin * 60 * 60 * 1000
> +
> +              // Normally a scheduled run, but see above. Go back as far as the last successful run
> +              // of this workflow to make sure we are not leaving anyone behind on GHA failures.
> +              return (await github.rest.actions.listWorkflowRuns({
> +                ...context.repo,
> +                workflow_id: 'labels.yml',
> +                event: context.eventName,

I looked into fetching the workflow run with graphql - and gave up after a few minutes. Seems like REST and GraphQL are not on-par feature-wise, some things are possible one way, some the other way. I think it would be possible somehow, but not in a straight-forward way, introducing more complexity.

I'll stick with `event = 'schedule'`.
