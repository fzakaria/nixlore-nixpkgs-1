From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING.md: Add commit conventions for reverts
Date: Sun, 06 Jul 2025 19:37:43 +0000
Message-ID: <422793.rc2188530690@nixpkgs.nixlore.dev>
In-Reply-To: <422793.patch.58cbf97df6bd@nixpkgs.nixlore.dev>
References: <422793@nixpkgs.nixlore.dev> <422793.patch.58cbf97df6bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422793#discussion_r2188530690
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -524,6 +524,12 @@ To get a sense for what changes are considered mass rebuilds, see [previously me
>    - [Commit conventions](./nixos/README.md#commit-conventions) for changes to `nixos`.
>    - [Commit conventions](./doc/README.md#commit-conventions) for changes to `doc`, the Nixpkgs manual.
>  
> +- When reverting a commit, use the generated summary line `Revert "..."` and `Reapply "..."`.
> +  For repeated reverts and reapply commits, the summary line it may be simplified if it gets too complex.
> +  Include an explanation for why the revert is needed in the commit message body.
> +  If there are any additional fixes, put the fixes in separate commits.
> +  The revert commit should only revert the original change.

I think it's also fine to have a single commit that reverts some change and also does other stuff to keep the package working, but in that case it should follow the normal commit guidelines and just mention that it includes a revert.
