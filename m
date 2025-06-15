From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflow/labels: switch to a scheduled trigger
Date: Sun, 15 Jun 2025 04:53:31 +0000
Message-ID: <416808.rc2147427232@nixpkgs.nixlore.dev>
In-Reply-To: <416808.patch.4d537009c6d2@nixpkgs.nixlore.dev>
References: <416808@nixpkgs.nixlore.dev> <416808.patch.4d537009c6d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416808#discussion_r2147427232
X-GitHub-Login: MattSturgeon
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

How does this behave on non-scheduled runs? In those scenarios, `eventName` would be something else (e.g. `workflow_dispatch`), and the last successful run could either be very recent or _very_ old.

"See above" implies this case is already handled, but I figured I'd ask anyway :grinning:
