From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] workflows/labels: manage approval labels
Date: Tue, 10 Jun 2025 20:29:51 +0000
Message-ID: <415259.rc2138717940@nixpkgs.nixlore.dev>
In-Reply-To: <415259.patch.a34a22d8b952@nixpkgs.nixlore.dev>
References: <415259@nixpkgs.nixlore.dev> <415259.patch.a34a22d8b952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415259#discussion_r2138717940
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/dismissed-review.yml b/.github/workflows/dismissed-review.yml
> @@ -0,0 +1,65 @@
> [...]
> +            // different base branches or head branches.
> +            const { head_repository, head_sha, repository } = context.payload.workflow_run
> +            await Promise.all(
> +              (await github.paginate(github.rest.repos.listPullRequestsAssociatedWithCommit, {
> +                owner: head_repository.owner.login,
> +                repo: head_repository.name,
> +                commit_sha: head_sha
> +              }))

YES!
