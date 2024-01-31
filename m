From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: add clarification on logical unit for each commit
Date: Wed, 31 Jan 2024 09:40:17 +0000
Message-ID: <285193.rc1472552514@nixpkgs.nixlore.dev>
In-Reply-To: <285193.rc1472362930@nixpkgs.nixlore.dev>
References: <285193@nixpkgs.nixlore.dev> <285193.rc1472362930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285193#discussion_r1472552514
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

> There are too many combinations of what a committer/merger thinks should be merged with a squash commit or not

I think most effective way to reduce back-and-forth between reviewers and contributors would be to give contributors room for "ideally one, but up to 3 commits per package/module/unit per PR", before a reviewer have grounds to request a squash. This would allow a commit for both the intended change, a bump and a cleanup commit. "3" is subject to bikeshedding
