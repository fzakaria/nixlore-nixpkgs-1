From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] workflows/labels: manage approval labels
Date: Tue, 10 Jun 2025 13:36:45 +0000
Message-ID: <415259.rc2137929109@nixpkgs.nixlore.dev>
In-Reply-To: <415259.rc2137865434@nixpkgs.nixlore.dev>
References: <415259@nixpkgs.nixlore.dev> <415259.rc2137865434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415259#discussion_r2137929109
X-GitHub-Login: wolfgangwalther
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

So, this uses this endpoint: https://docs.github.com/en/rest/commits/commits?apiVersion=2022-11-28#list-pull-requests-associated-with-a-commit

It says:

> Lists the merged pull request that introduced the commit to the repository. If the commit is not present in the default branch, it will return merged and open pull requests associated with the commit.

I don't think "closed" (non-merged) PRs will show here. I assumed it's impossible to create a merged and an open PR *on the same head SHA*, but maybe I'm wrong.

In any case there are two things here to check:
- Given the wording, we might want to double check what happens when the same commit has been merged into the main branch in the fork already. Would it still return open PRs against nixos/nixpkgs?
- We need to filter for PRs targeting the nixos/nixpkgs repo. I had intended to do that, but forgot. Thanks for reminding me!
