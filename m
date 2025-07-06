From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING.md: Add commit conventions for reverts
Date: Sun, 06 Jul 2025 19:34:54 +0000
Message-ID: <422793.rc2188528976@nixpkgs.nixlore.dev>
In-Reply-To: <422793.rc2188131814@nixpkgs.nixlore.dev>
References: <422793@nixpkgs.nixlore.dev> <422793.rc2188131814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422793#discussion_r2188528976
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -524,6 +524,12 @@ To get a sense for what changes are considered mass rebuilds, see [previously me
> [...]
>    - [Commit conventions](./doc/README.md#commit-conventions) for changes to `doc`, the Nixpkgs manual.
>  
> +- When reverting a commit, use the generated summary line `Revert "..."` and `Reapply "..."`.
> +  (For repeated reverts and reapply commits, the summary line it may be simplified if it gets too complex.)
> +  Include an explanation for why the revert is needed in the commit message body.
> +  If there are any additional fixes, put the fixes in separate commits.
> +  The revert commit should only revert the original change.
> +

> But this would happen before merge. Thus, squash merging to fix it would not work, because CI would fail at this time and then you couldn't merge (if we properly implement required status checks).

That's true, but in the current system without required status checks this is workable. I think we should start by making it a non-required check, and then see if we have consensus for making it a hard requirement, because even having an overridable CI failure would be a much better situation than today.
