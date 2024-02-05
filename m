From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: add clarification on logical unit for each commit
Date: Mon, 05 Feb 2024 16:00:50 +0000
Message-ID: <285193.rc1478482065@nixpkgs.nixlore.dev>
In-Reply-To: <285193.rc1472362930@nixpkgs.nixlore.dev>
References: <285193@nixpkgs.nixlore.dev> <285193.rc1472362930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285193#discussion_r1478482065
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -509,7 +510,11 @@ To get a sense for what changes are considered mass rebuilds, see [previously me
> [...]
>  [commit-conventions]: #commit-conventions
>  
> -- Create a commit for each logical unit.
> +- Create a commit for each logical unit at the Nixpkgs level.
> +  This means that you should rarely break multiple changes in the same file into different logical units, because that's too fine-grained at the Nixpkgs level.
> +  Some cases where you'd do so are when each change is linked to a different change in Nixpkgs as a whole.
> +  For example, if you're refactoring multiple files due to the same change, this is considered a logical unit, and should be in the same commit.
> +  However, fixing different packages due to unrelated issues should ideally be in different commits, even if they're included in the same PR.

> What we want to discourage are fixup commits like package: address review comments

Actually I'd like to contest even that. I've done PRs (e.g. https://github.com/NixOS/nixpkgs/pull/278805) with very carefully crafted commit histories, where each commit is a logical unit. After the review, it would be very tedious to amend each commit with its own changes, potentially requiring conflict resolution at every step. So just adding a commit that addresses the review altogether saves a lot of time and sanity.

It might be best for this section to not give any concrete guidelines, but rather just list good and bad examples.
