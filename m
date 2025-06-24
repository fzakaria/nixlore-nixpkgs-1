From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] workflows/labels: manage stale & merge conflict labels
Date: Tue, 24 Jun 2025 16:09:44 +0000
Message-ID: <419481.rc2164414251@nixpkgs.nixlore.dev>
In-Reply-To: <419481.patch.36e9fe9e7d85@nixpkgs.nixlore.dev>
References: <419481@nixpkgs.nixlore.dev> <419481.patch.36e9fe9e7d85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419481#discussion_r2164414251
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/labels.yml b/.github/workflows/labels.yml
> @@ -128,102 +123,68 @@ jobs:
> [...]
> -                      status: 'success',
> -                      exclude_pull_requests: true,
> -                      head_sha: pull_request.head.sha
> -                    })).data.workflow_runs[0]?.id
> -
> -                  // Newer PRs might not have run Eval to completion, yet. We can skip them, because this
> -                  // job will be run as part of that Eval run anyway.
> -                  if (log('Last eval run', run_id ?? '<pending>', !run_id))

> Wait but #419600 still has no rebuild labels?

[Logs](https://github.com/NixOS/nixpkgs/actions/runs/15854570902/job/44696959165?pr=419600#step:4:227):
```
cutoff timestamp: 1970-01-01T00:00:00.000Z
PR #419600 - Last updated at: 2025-06-24T15:22:45Z
PR #419600 - URL: https://github.com/NixOS/nixpkgs/pull/419600
PR #419600 - Last eval run: <pending> (skipped)
```
Could it be an issue with running just before/after this was merged/reverted? "Last evl run: \<pending\>" is only printed by the current code, not the code added in this PR.
