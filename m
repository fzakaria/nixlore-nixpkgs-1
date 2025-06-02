From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] workflows/check-cherry-picks: post review comments
Date: Mon, 02 Jun 2025 15:06:02 +0000
Message-ID: <412068.rc2121445344@nixpkgs.nixlore.dev>
In-Reply-To: <412068.rc2121397729@nixpkgs.nixlore.dev>
References: <412068@nixpkgs.nixlore.dev> <412068.rc2121397729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412068#discussion_r2121445344
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/dismissed-review.yml b/.github/workflows/dismissed-review.yml
> @@ -0,0 +1,30 @@
> [...]
> +          script: |
> +            await github.graphql(`mutation($node_id:ID!) {
> +              minimizeComment(input: {
> +                classifier: RESOLVED,
> +                subjectId: $node_id
> +              })
> +              { clientMutationId }
> +            }`, { node_id: context.payload.review.node_id })

Seems like I never ran the dismissed-review workflow in my fork. I did run the very same graphql query, but only via the `check-cherry-picks.yml` path.

[And the `pull_request_review` event runs in the same context as `pull_request`](https://github.com/orgs/community/discussions/55940) (not `pull_request_target`) - so it doesn't have any write permissions. And we won't be able to set them via app-token either.

There is no `pull_request_review_target`, unfortunately.

I think we have two ways to go from here:
- Do some crazy hackery by running an empty `pull_request_review` workflow, then run a second workflow on the [`workflow_run` event](https://docs.github.com/en/actions/writing-workflows/choosing-when-your-workflow-runs/events-that-trigger-workflows#workflow_run) afterwards to make the graphql query. This would have permissions.
- Just remove this step. This would mean that resolving a review comment by force-pushing (and making the diffs/errors disappear) would *still* work. But when a committer dismisses the review manually, the thread stays open and is not minimized.

That's maybe not too bad - assuming that the next thing to do after dismissal is a merge anyway, it doesn't matter much at this stage.

Thus - I will remove that part.
