From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflow/labels: switch to a scheduled trigger
Date: Sun, 15 Jun 2025 08:47:46 +0000
Message-ID: <416808.rc2147495242@nixpkgs.nixlore.dev>
In-Reply-To: <416808.rc2147427232@nixpkgs.nixlore.dev>
References: <416808@nixpkgs.nixlore.dev> <416808.rc2147427232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416808#discussion_r2147495242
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

"see above" is meant as "could also be workflow_dispatch, see above". Will clarify that.

You're right - this is a problem. The default setting of 0 to get to there for the workflow_dispatch... will potentially run a *very long* job. So the reason I need `event` here is, because I need to filter out those running on `pull_request_target` via `workflow_call`. Those only deal with a single PR and can't be taken into account here. (No, the `exclude_pull_requests` doesn't do that, it just shapes the response).

So, I think the best option is to hardcode `event: 'schedule'`. This will cause some duplicated work for the next scheduled trigger, when somebody ran it manually via UI, but that shouldn't be a problem. It's a much better default.
