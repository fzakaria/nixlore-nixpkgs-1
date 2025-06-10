From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] workflows/labels: manage approval labels
Date: Tue, 10 Jun 2025 15:44:39 +0000
Message-ID: <415259.rc2138247396@nixpkgs.nixlore.dev>
In-Reply-To: <415259.rc2137865434@nixpkgs.nixlore.dev>
References: <415259@nixpkgs.nixlore.dev> <415259.rc2137865434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415259#discussion_r2138247396
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/dismissed-review.yml b/.github/workflows/dismissed-review.yml
> @@ -0,0 +1,55 @@
> [...]
> +            // PRs from forks don't have any PRs associated by default.
> +            // Thus, we request the PR number with an API call *to* the fork's repo.
> +            const { head_repository, head_sha } = context.payload.workflow_run
> +            const pull_number = (await github.rest.repos.listPullRequestsAssociatedWithCommit({
> +              owner: head_repository.owner.login,
> +              repo: head_repository.name,
> +              commit_sha: head_sha
> +            })).data[0].number

> Interesting. They do go _towards_ different branches, though. I didn't have that in mind...

This used to happen all the time in Nixpkgs when we had the mass-ping problem that @infinisil solved in https://github.com/NixOS/nixpkgs/pull/336261. There'd be one PR targeting master, then _the same commit_ as a PR targeting staging.

Doesn't happen very much any more.
