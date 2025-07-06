From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING.md: Add commit conventions for reverts
Date: Sun, 06 Jul 2025 09:40:18 +0000
Message-ID: <422793.rc2188132681@nixpkgs.nixlore.dev>
In-Reply-To: <422793.patch.58cbf97df6bd@nixpkgs.nixlore.dev>
References: <422793@nixpkgs.nixlore.dev> <422793.patch.58cbf97df6bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422793#discussion_r2188132681
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -524,6 +524,12 @@ To get a sense for what changes are considered mass rebuilds, see [previously me
>    - [Commit conventions](./nixos/README.md#commit-conventions) for changes to `nixos`.
>    - [Commit conventions](./doc/README.md#commit-conventions) for changes to `doc`, the Nixpkgs manual.
>  
> +- When reverting a commit, use the generated summary line `Revert "..."` and `Reapply "..."`.
> +  (For repeated reverts and reapply commits, the summary line it may be simplified if it gets too complex.)
> +  Include an explanation for why the revert is needed in the commit message body.
> +  If there are any additional fixes, put the fixes in separate commits.
> +  The revert commit should only revert the original change.

*Iff* we were to *require* a commit hash referencing the reverted commit in the commit message body, we could write a CI check similar to the check-cherry-picks script to check on reverts, whether they fully match or not. This would help enforcing these aspects mentioned here.
