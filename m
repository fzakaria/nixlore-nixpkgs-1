From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/{labels,reviewers}: fix concurrency groups for nested workflows
Date: Fri, 13 Jun 2025 15:19:15 +0000
Message-ID: <416448.rc2145320947@nixpkgs.nixlore.dev>
In-Reply-To: <416448.patch.6793e238faef@nixpkgs.nixlore.dev>
References: <416448@nixpkgs.nixlore.dev> <416448.patch.6793e238faef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416448#discussion_r2145320947
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/README.md b/.github/workflows/README.md
> @@ -18,3 +18,25 @@ Some architectural notes about key decisions and concepts in our workflows:
> [...]
> +
> +- Because we want to run jobs for different events at same time, we add `github.event_name` to the key. This is the case for the `pull_request` which runs on changes to the workflow files to test the new files and the same workflow from the base branch run via `pull_request_event`.
> +
> +- We don't want workflows of different Pull Requests to cancel each other, so we include `github.event.pull_request.number`. The [GitHub docs](https://docs.github.com/en/actions/writing-workflows/choosing-what-your-workflow-does/control-the-concurrency-of-workflows-and-jobs#example-using-a-fallback-value) show using `github.head_ref` for this purpose, but this doesn't work well with forks: Different users could have the same head branch name in their forks and run CI for their PRs at the same time.
> +
> +- Sometimes, there is no `pull_request.number`. That's the case for `push` or `workflow_run` events. In this case, we add a fallback of `github.run_id`, to make sure that those run to completion in any case.
> +
> +- Of course, we run multiple workflows at the same time, so we add `github.workflow` to the key. Otherwise workflows would cancel each other.

TIL; before your recent PRs I'd always assumed concurrency groups were intrinsically per-workflow, such that `workflow_a.yml` can't ever cancel `workflow_b.yml`. :see_no_evil:
