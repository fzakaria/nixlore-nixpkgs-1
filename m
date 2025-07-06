From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING.md: Add commit conventions for reverts
Date: Sun, 06 Jul 2025 19:31:25 +0000
Message-ID: <422793.rc2188526314@nixpkgs.nixlore.dev>
In-Reply-To: <422793.rc2188131814@nixpkgs.nixlore.dev>
References: <422793@nixpkgs.nixlore.dev> <422793.rc2188131814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422793#discussion_r2188526314
X-GitHub-Login: wolfgangwalther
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

Hm, so the only way we could enforce a commit message in the revert commit is by checking this in CI. Basic linting the commit messages is wished for anyway.

But this would happen before merge. Thus, squash merging to fix it would not work, because CI would fail at this time and then you couldn't merge (if we properly implement required status checks).

So the only way to *force* it, would be to disallow UI-reverts. We can do so by blocking branch creation for `revert-` branches.
