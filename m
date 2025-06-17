From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] workflows/{pr,push}: init
Date: Tue, 17 Jun 2025 20:38:25 +0000
Message-ID: <415006.rc2153127883@nixpkgs.nixlore.dev>
In-Reply-To: <415006.rc2148891330@nixpkgs.nixlore.dev>
References: <415006@nixpkgs.nixlore.dev> <415006.rc2148891330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415006#discussion_r2153127883
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/README.md b/.github/workflows/README.md
> @@ -29,7 +29,7 @@ Thus, it is important how to construct the group keys:
>  
>  - We don't want workflows of different Pull Requests to cancel each other, so we include `github.event.pull_request.number`. The [GitHub docs](https://docs.github.com/en/actions/writing-workflows/choosing-what-your-workflow-does/control-the-concurrency-of-workflows-and-jobs#example-using-a-fallback-value) show using `github.head_ref` for this purpose, but this doesn't work well with forks: Different users could have the same head branch name in their forks and run CI for their PRs at the same time.
>  
> -- Sometimes, there is no `pull_request.number`. That's the case for `push` or `workflow_run` events. To ensure non-PR runs are never cancelled, we add a fallback of `github.run_id`. This is a unique value for each workflow run.
> +- Sometimes, there is no `pull_request.number`. That's the case for `workflow_run` events. To ensure non-PR runs are never cancelled, we add a fallback of `github.run_id`. This is a unique value for each workflow run.

Right, makes no sense to try to keep track of the events there - this will get out of sync soon. So removed that sentence.
