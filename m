From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] workflows/labels: manage approval labels
Date: Fri, 13 Jun 2025 12:44:15 +0000
Message-ID: <415259.c2970278351@nixpkgs.nixlore.dev>
In-Reply-To: <415259@nixpkgs.nixlore.dev>
References: <415259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415259#issuecomment-2970278351
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I assume the scenario GitHub is protecting us from is a user modifying a `pull_request_review` workflow on their fork, so that when run it does something unexpected that _our_ non-fork workflow wouldn't?
> 
> I believe users could also add _entirely new_ workflows to their fork and run them on PRs to the main repo, if not for these security settings?

Both correct.
 
> Although from a security perspective there's little difference between a fork having additional workflows and a fork having modified workflows.

I think the difference is in terms of whose resources are used. Anybody could create pull_request workflows in a PR and do bad things like mining crypto or whatever.

> Based on that wording, it sounds like `pull_request_target` would also not trigger on events in forks, but IIUC that's not correct because the workflow is read from the non-fork repo for `_target` events?

Correct. `pull_request` is the same as `pull_request_review` - it would require approval. `pull_request_target` does not, because it runs "in the context of the base branch".

So yeah, the very same reason why we need to make this whole dance with `workflow_run` to get a workflow with secrets/permissions to run causes this "require approval" thing.

I see two ways to deal with that here:
- We can either say we're confident with the first option in the screenshot "first-time contributor *and* new on GitHub" - and then for those that still need their workflows approved manually, we live with that.
- Or we can switch to a periodic workflow approach, where we don't trigger on the review event, but just scan those PRs every now and then. We probably don't need to scan too many PRs every time, because [we can sort them by `updated`](https://docs.github.com/en/rest/pulls/pulls?apiVersion=2022-11-28#list-pull-requests), and then paginate through the result until we get to PRs that were updated before we last ran the action.

The latter would also be required if we want to manage the "merge conflict" label via actions as well.

Edit: Of course, a hybrid approach would also work. Still keep the review event, so we get quick labeling for known contributors - but then come back periodically and update PRs for first-time contributors as well. Not sure whether we could get rid of the "Some workflows need approval" button in the PRs, though.
