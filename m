From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: add clarification on logical unit for each commit
Date: Wed, 31 Jan 2024 09:33:43 +0000
Message-ID: <285193.rc1472544167@nixpkgs.nixlore.dev>
In-Reply-To: <285193.rc1472362930@nixpkgs.nixlore.dev>
References: <285193@nixpkgs.nixlore.dev> <285193.rc1472362930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285193#discussion_r1472544167
X-GitHub-Login: pbsds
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

IMO mega-commits (except `treewide`) should be avoided. Large changes should be split into multiple commits in a way that first and foremost minimize the review effort. Each change can then also be reverted in isolation, and carry more specific and useful context in their commit message body. (The commit messages by `nix-update --commit` are a good example of why bump commits should be separate)

Example where the diff in the `/files` endpoint completely fails to show the true change compared to reviewing each commit: #271476

What we want to discourage are fixup commits like `package: address review comments` _(unless the review is understood to take a long time and a squash will no matter what have to be a part of the final touch-ups anyway)_ or `package: do x` followed by a `package: undo x and do y` which got added after review. Those should be squashed
