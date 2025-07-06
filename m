From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING.md: Add commit conventions for reverts
Date: Sun, 06 Jul 2025 09:36:55 +0000
Message-ID: <422793.rc2188131814@nixpkgs.nixlore.dev>
In-Reply-To: <422793.patch.58cbf97df6bd@nixpkgs.nixlore.dev>
References: <422793@nixpkgs.nixlore.dev> <422793.patch.58cbf97df6bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422793#discussion_r2188131814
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

In general, I agree, but there's one thing to consider: When using GitHub's "revert" button for a quick revert, you will end up with the right summary line, but without explanation in the commit message body (and also without a commit reference, which, IIRC, is added by a `git revert` on the command line).

I think we should be explicit about whether "revert via UI" is considered OK, under which circumstances, what to do with the commit message etc. - or whether all reverts should happen via CLI.
