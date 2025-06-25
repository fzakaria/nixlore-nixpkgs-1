From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Reapply "workflows/labels: manage stale & merge conflict labels"
Date: Wed, 25 Jun 2025 09:33:10 +0000
Message-ID: <419654.rc2166272328@nixpkgs.nixlore.dev>
In-Reply-To: <419654.rc2166057182@nixpkgs.nixlore.dev>
References: <419654@nixpkgs.nixlore.dev> <419654.rc2166057182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419654#discussion_r2166272328
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/labels.yml b/.github/workflows/labels.yml
> @@ -271,7 +278,7 @@ jobs:
>                      // On the first pass of the day, we just fetch the pull request, which triggers
>                      // the creation. At this stage, the label is likely not updated, yet.
>                      // The second pass will then read the result from the first pass and set the label.
> -                    '2.status: merge conflict': !pull_request.merge_commit_sha,
> +                    '2.status: merge conflict': merge_commit_sha_valid && !pull_request.merge_commit_sha,

We could consider launching a delayed "set the merge conflict label" task.

This could be an async function run by this step (which would cause this job to show as running for a long time, even though most of that time is just waiting to start the delayed task).

It could also be a workflow_call or workflow_dispatch, or even an `on: workflow_run` that launches a separate workflow dedicated to the stale label.

---

One way we could handle it would be to write a list of PRs for which we aren't confident of the "stale" state, then print that list to `GITHUB_OUTPUT` at the end of the step.

If the output is non-empty, another step (or another job) waits for 3m and re-checks-&-sets the "stale" label just for those PRs.

---

Another approach would be to stick to a single "step", but have the individual `handle(pr)` _await_ a delayed `checkStaleAgain()` function if it is not confident it already has an accurate "stale" state. This would effectively mean that some `handle()` calls take ~3m while others take seconds.

Or a simpler version of the above, where at the start of the `handle(pr)` call, it sleeps for 3m if it's not confident, then fetches the PR info again and carries on with the existing implementation. This approach may avoid labels getting out-of-sync during that 3m window.
