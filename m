From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/labels: label stale issues
Date: Wed, 25 Jun 2025 14:00:22 +0000
Message-ID: <419878.rc2166796501@nixpkgs.nixlore.dev>
In-Reply-To: <419878.patch.2fa1151e5444@nixpkgs.nixlore.dev>
References: <419878@nixpkgs.nixlore.dev> <419878.patch.2fa1151e5444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419878#discussion_r2166796501
X-GitHub-Login: MattSturgeon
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

I'm a little concerned about the readability of another nested conditional block.

Perhaps we could extract this `else` block into a named function?

```js
if (!item.pull_request) {
  stats.issues++
} else {
  stats.prs++
  Object.assign(labelsMap, await handlePullRequest(item))
  // or: await handlePullRequest(labelsMap, item)
}
```

Extracting to a function will make the diff noisier, but I think the end result will be easier to follow.

This would also allow avoiding the `!` without loosing readablilty:

```js
if (item.pull_request) {
  stats.prs++
  Object.assign(labelsMap, await handlePullRequest(item))
} else {
  stats.issues++
}
```

And would set-up for any issue-specific labels in the future:

```js
if (item.pull_request) {
  stats.prs++
  Object.assign(labelsMap, await handlePullRequest(item))
} else {
  stats.issues++
  Object.assign(labelsMap, await handleIssue(item))
}
```
