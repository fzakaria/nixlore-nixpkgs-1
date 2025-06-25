From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Reapply "workflows/labels: manage stale & merge conflict labels"
Date: Wed, 25 Jun 2025 10:25:30 +0000
Message-ID: <419654.rc2166376123@nixpkgs.nixlore.dev>
In-Reply-To: <419654.rc2166057182@nixpkgs.nixlore.dev>
References: <419654@nixpkgs.nixlore.dev> <419654.rc2166057182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419654#discussion_r2166376123
X-GitHub-Login: wolfgangwalther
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

I think we can do much simpler. This is just bad:

```javascript
// The search result is of a format that works for both issues and pull requests and thus
// does not have all fields of a full pull_request response. Notably, it is missing `head.sha`,
// which we need to fetch the workflow run below. This field is already available non-search sources.
// This API request is also important for the merge-conflict label, because it triggers the
// creation of a new test merge commit. This is needed to actually determine the state of a PR.
const pull_request = item.head ? item : (await github.rest.pulls.get({
  ...context.repo,
  pull_number
})).data
```

First of all, when we moved from `/search` to `/pulls`... instead of adjusting the comment, I should have removed the `item.head ? ` shortcut. :see_no_evil: We always *need* that request to actually trigger merge commit creation.. as the remainder of the comment says. This is now effectively disabled, so merge-conflict detection will not work anywhere :D

And now we come to the conclusion that we need to fetch the latest pull_request data on pull-request events, too. So this becomes as simple as:

```javascript
// This API request is important for the merge-conflict label, because it triggers the
// creation of a new test merge commit. This is needed to actually determine the state of a PR.
const pull_request = (await github.rest.pulls.get({
  ...context.repo,
  pull_number
})).data
```
