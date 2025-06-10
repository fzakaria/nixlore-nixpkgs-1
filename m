From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] workflows/labels: manage approval labels
Date: Tue, 10 Jun 2025 15:37:03 +0000
Message-ID: <415259.rc2138231965@nixpkgs.nixlore.dev>
In-Reply-To: <415259.rc2137865434@nixpkgs.nixlore.dev>
References: <415259@nixpkgs.nixlore.dev> <415259.rc2137865434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415259#discussion_r2138231965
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

I think it's definitely possible to open a PR twice then merge one of them.

https://github.com/philiptaron/nixpkgs/pulls shows two PRs from the same branch and same commit open. They're even from two separate users! (Did you know that you can open a PR on a third person's repository?!)
