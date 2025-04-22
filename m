From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: Clarify commit separation convention
Date: Tue, 22 Apr 2025 21:51:13 +0000
Message-ID: <400934.rc2054938270@nixpkgs.nixlore.dev>
In-Reply-To: <400934.rc2054867150@nixpkgs.nixlore.dev>
References: <400934@nixpkgs.nixlore.dev> <400934.rc2054867150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400934#discussion_r2054938270
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -491,19 +491,27 @@ To get a sense for what changes are considered mass rebuilds, see [previously me
>  ## Commit conventions
>  [commit-conventions]: #commit-conventions
>  
> -- Create a commit for each logical unit.
> +- A commit should _only_ be split into more commits if it's not independent and understandable by itself.

(edit: I wrote and published this before seeing @infinisil's comment above. It may not make sense in context)

I think part of the confusion is this fragment:

> A commit should _only_ be split into more commits if it's not independent

It's hard for me to imagine how a commit that is not independent would become independent by splitting it up. Commits that are not independent generally are fixed by combining them with other commits so they can stand alone.

To try to make a suggestion:

- Commits should "stand alone". We should be able to merge the first N commits of your PR without breaking nixpkgs.
- That doesn't mean you should do all your work in 1 big commit. Strive to tell a comprehensible story with your commits. It's easier to review a refactor commit independently of a bugfix.
