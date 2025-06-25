From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/labels: fix merge conflict label
Date: Wed, 25 Jun 2025 10:59:54 +0000
Message-ID: <419836.rc2166436019@nixpkgs.nixlore.dev>
In-Reply-To: <419836.patch.59ac9479e467@nixpkgs.nixlore.dev>
References: <419836@nixpkgs.nixlore.dev> <419836.patch.59ac9479e467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419836#discussion_r2166436019
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/labels.yml b/.github/workflows/labels.yml
> @@ -136,12 +136,9 @@ jobs:
> [...]
> -                // The search result is of a format that works for both issues and pull requests and thus
> -                // does not have all fields of a full pull_request response. Notably, it is missing `head.sha`,
> -                // which we need to fetch the workflow run below. This field is already available non-search sources.
> -                // This API request is also important for the merge-conflict label, because it triggers the
> +                // This API request is important for the merge-conflict label, because it triggers the
>                  // creation of a new test merge commit. This is needed to actually determine the state of a PR.
> -                const pull_request = item.head ? item : (await github.rest.pulls.get({
> +                const pull_request = (await github.rest.pulls.get({

This also fires off an extra request while iterating through the `allPulls` items.

1. Does the `github.rest.pulls.list` request trigger creation of the merge commit, or do we still need a `github.rest.pulls.get` to do that?
2. Is there a way to distinguish `allPulls` items from a `pull_request` context item?

If the answer to 1 is _"listing PRs doesn't trigger a merge commit"_ then this is perfect.

If the answer is _"listing PRs does trigger a merge commit, but there's no way to distinguish between `allPulls` items and an `pull_request` context item"_, then we should consider how we can refactor in a follow up PR.

Either way, this fixes the issue, so whether or not it is perfect in the `allPulls` case shouldn't block merging, assuming we have the headroom in our ratelimit (which we do).
