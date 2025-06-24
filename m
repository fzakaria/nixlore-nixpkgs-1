From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] workflows/labels: manage stale & merge conflict labels
Date: Tue, 24 Jun 2025 16:56:15 +0000
Message-ID: <419481.rc2164494110@nixpkgs.nixlore.dev>
In-Reply-To: <419481.rc2164414251@nixpkgs.nixlore.dev>
References: <419481@nixpkgs.nixlore.dev> <419481.rc2164414251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419481#discussion_r2164494110
X-GitHub-Login: wolfgangwalther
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

Can't find any obvious reason why this wasn't labeled. But there are more: https://github.com/NixOS/nixpkgs/pulls?page=1&q=is%3Aopen%20is%3Apr%20-label%3A%2210.rebuild-linux%3A%200%22%20-label%3A%2210.rebuild-linux%3A%201%22%20-label%3A%2210.rebuild-linux%3A%201-10%22%20-label%3A%2210.rebuild-linux%3A%2011-100%22%20-label%3A%2210.rebuild-linux%3A%20101-500%22%20-label%3A%2210.rebuild-linux%3A%20501%2B%22

Of course, if the PR workflow fails, then those labels can't be added. But there are plenty of others with exactly the same pattern. The first of those that is still open, that I can find, is #417746. Eval succeeded fine, but no rebuild labels.

Log looks the same - can't find the workflow run.

This was June 18th, 5:50 UTC.
