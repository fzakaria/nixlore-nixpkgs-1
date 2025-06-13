From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/{labels,reviewers}: fix concurrency groups for nested workflows
Date: Fri, 13 Jun 2025 15:13:37 +0000
Message-ID: <416448.rc2145311390@nixpkgs.nixlore.dev>
In-Reply-To: <416448.patch.6793e238faef@nixpkgs.nixlore.dev>
References: <416448@nixpkgs.nixlore.dev> <416448.patch.6793e238faef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416448#discussion_r2145311390
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/README.md b/.github/workflows/README.md
> @@ -18,3 +18,25 @@ Some architectural notes about key decisions and concepts in our workflows:
> [...]
> +
> +We use [GitHub's Concurrency Groups](https://docs.github.com/en/actions/writing-workflows/choosing-what-your-workflow-does/control-the-concurrency-of-workflows-and-jobs) to cancel older jobs on force pushes to Pull Requests.
> +When two workflows are in the same group, a newer workflow cancels an older workflow.
> +Thus, it is important how to construct the group keys:
> +
> +- Because we want to run jobs for different events at same time, we add `github.event_name` to the key. This is the case for the `pull_request` which runs on changes to the workflow files to test the new files and the same workflow from the base branch run via `pull_request_event`.
> +
> +- We don't want workflows of different Pull Requests to cancel each other, so we include `github.event.pull_request.number`. The [GitHub docs](https://docs.github.com/en/actions/writing-workflows/choosing-what-your-workflow-does/control-the-concurrency-of-workflows-and-jobs#example-using-a-fallback-value) show using `github.head_ref` for this purpose, but this doesn't work well with forks: Different users could have the same head branch name in their forks and run CI for their PRs at the same time.

> Different users could have the same head branch name in their forks and run CI for their PRs at the same time.

I assumed that `head_ref` would be `refs/pull/1234/head`. Is it actually the branch name? :eyes:
