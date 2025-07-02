From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CONTRIBUTING.md: shorten for readability
Date: Wed, 02 Jul 2025 14:07:36 +0000
Message-ID: <421104.rc2180161294@nixpkgs.nixlore.dev>
In-Reply-To: <421104.rc2177327556@nixpkgs.nixlore.dev>
References: <421104@nixpkgs.nixlore.dev> <421104.rc2177327556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421104#discussion_r2180161294
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -185,31 +190,32 @@ Review uncommitted changes:
> [...]
> +Everyone should read and understand these standards before submitting a pull request.
>  
>  ### Rebasing between branches (i.e. from master to staging)
>  [rebase]: #rebasing-between-branches-ie-from-master-to-staging
>  
> -From time to time, changes between branches must be rebased, for example, if the number of new rebuilds they would cause is too large for the target branch.
> +Sometimes, changes must be rebased between branches.
> +One example is, if the number of rebuilds caused is too large for the target branch.

I think the confusion comes from the subtle difference between references (like branches) and specific revisions (i.e. commits).

Sometimes you'll see this subtlety reflected in PR API payloads, such as `pull_request.base.sha`, but usually the user-facing side of GitHub only shows the branch name you intend to merge into, calling it the "base branch".

This isn't the only example of poor terminology coming from GitHub... _\*cough\* pull request vs merge request_

---

Essentially, the base and target _commits_ may differ, but they are always on the same branch.

Unless you are merging with `--allow-unrelated-histories` (which would've been done when NixOS and nixpkgs were combined)... In that niche scenario, there is **no** base commit at all, only a base/target branch.

---

I do agree that "target" is a better name for the branch you wish to merge into, however as you pointed out, GitHub calls it the "base" branch. Hence, I question whether we should be consistent?
