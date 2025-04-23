From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: Clarify commit separation convention
Date: Wed, 23 Apr 2025 17:24:12 +0000
Message-ID: <400934.rc2056555924@nixpkgs.nixlore.dev>
In-Reply-To: <400934.rc2055743783@nixpkgs.nixlore.dev>
References: <400934@nixpkgs.nixlore.dev> <400934.rc2055743783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400934#discussion_r2056555924
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -491,19 +491,27 @@ To get a sense for what changes are considered mass rebuilds, see [previously me
> [...]
> -- For consistency, there should not be a period at the end of the commit message's summary line (the first line of the commit message).
> +  For example:
> +  - If you have commits `pkg-name: oh, forgot to insert whitespace`: squash commits in this case. Use `git rebase -i`.
> +    See [Squashing Commits](https://git-scm.com/book/en/v2/Git-Tools-Rewriting-History#_squashing) for additional information.
> +
> +> [!Note]
> +> Reviewers should _not_ ask commit authors to make changes to the commit history unless it _clearly_ violates a written guideline.
> +> Notably there is a wide range of acceptable options for the commit history, ranging from many small independent commits to larger commits that are still independent and understandable by themselves.

> I also think it’s basically okay to do minor fixes or clean‐ups in a version bump commit, for instance.

That's something that I really dislike. I'd really like to understand whether a version bump forces us to make any other changes to keep the package building - and anything else in there, just blurries the picture. This could easily be two commits, cleanup + bump.
