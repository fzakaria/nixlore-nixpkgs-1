From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CONTRIBUTING.md: shorten for readability
Date: Wed, 02 Jul 2025 13:54:37 +0000
Message-ID: <421104.rc2180130630@nixpkgs.nixlore.dev>
In-Reply-To: <421104.rc2177327556@nixpkgs.nixlore.dev>
References: <421104@nixpkgs.nixlore.dev> <421104.rc2177327556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421104#discussion_r2180130630
X-GitHub-Login: wolfgangwalther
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

I added the "original".

The terms "base" and "target" are imho used in the following meaning:
- The base branch is, where your "taking a turn" (in the commit history tree) and add your own commits.
- The target branch is the branch that your PR intends to merge *into*.

As such, the base branch is where you come *from*, and the target branch is where you go *to*.

I think that's roughly the meaning we use them in this document and also in the GHA workflows. That's *not* the terms used by GitHub in general, because a PR has a "base branch", which can be edited (which is actually what we call target).

With this in mind, a PR *can* have multiple base branches, if it based off of a `git merge-base` between two branches. But a PR can only have *one* target branch. If a PR has multiple base branches, you can switch the target branch freely between them, without rebasing.

In this terminology, the rebuilds are strictly meant for the *target* branch.
