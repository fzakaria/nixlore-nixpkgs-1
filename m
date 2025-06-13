From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] workflows/labels: manage approval labels
Date: Fri, 13 Jun 2025 12:56:59 +0000
Message-ID: <415259.c2970309235@nixpkgs.nixlore.dev>
In-Reply-To: <415259@nixpkgs.nixlore.dev>
References: <415259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415259#issuecomment-2970309235
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * Or we can switch to a periodic workflow approach, where we don't trigger on the review event, but just scan those PRs every now and then. We probably don't need to scan too many PRs every time, because [we can sort them by `updated`](https://docs.github.com/en/rest/pulls/pulls?apiVersion=2022-11-28#list-pull-requests), and then paginate through the result until we get to PRs that were updated before we last ran the action.
> 
> 
> The latter would also be required if we want to manage the "merge conflict" label via actions as well.

This sounds reasonable. It's frustrating that we can't use events to trigger adding labels without running into permission/security issues, but using `on: schedule` would certainly simplify the implementation. In practice, we could limit the result to all PRs updated since the last scheduled run and maybe do a pass each hour?

> Edit: Of course, a hybrid approach would also work. Still keep the review event, so we get quick labeling for known contributors - but then come back periodically and update PRs for first-time contributors as well. Not sure whether we could get rid of the "Some workflows need approval" button in the PRs, though.

This could also work. Maybe start of with a simple `on: schedule` workflow and consider adding back the `pull_request_review` triggers once it is working well?
