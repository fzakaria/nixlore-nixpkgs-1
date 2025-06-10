From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] workflows/labels: manage approval labels
Date: Tue, 10 Jun 2025 13:37:38 +0000
Message-ID: <415259.rc2137931060@nixpkgs.nixlore.dev>
In-Reply-To: <415259.rc2137881266@nixpkgs.nixlore.dev>
References: <415259@nixpkgs.nixlore.dev> <415259.rc2137881266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415259#discussion_r2137931060
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/labels.yml b/.github/workflows/labels.yml
> @@ -23,7 +32,107 @@ jobs:
> [...]
> +              // PRs from forks don't have any PRs associated by default.
> +              // Thus, we request the PR number with an API call *to* the fork's repo.
> +              const { head_repository, head_sha } = context.payload.workflow_run
> +              const { number } = (await github.rest.repos.listPullRequestsAssociatedWithCommit({
> +                owner: head_repository.owner.login,
> +                repo: head_repository.name,
> +                commit_sha: head_sha
> +              })).data[0]

Resolving this one, the same discussion as for the other applies here.
