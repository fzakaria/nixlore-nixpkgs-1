From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci: add mergify rules for nixpkgs
Date: Sun, 01 Dec 2024 14:11:38 +0000
Message-ID: <360340.rc1864906839@nixpkgs.nixlore.dev>
In-Reply-To: <360340.rc1864861582@nixpkgs.nixlore.dev>
References: <360340@nixpkgs.nixlore.dev> <360340.rc1864861582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360340#discussion_r1864906839
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.mergify.yml b/.mergify.yml
> @@ -0,0 +1,23 @@
> [...]
> +      - check-success=Request
> +      - check-success=Tag
> +      - check-success=editorconfig-check
> +      - check-success=label-pr
> +      - check-success=nix-files-parseable-check
> +      - check-success=nixfmt-check
> +      - check-success=nixpkgs-vet
> +    merge_method: rebase

It makes the git history more readable. I honestly don't see any pratical security win from having those signatures unless we make them mandatory for everyone and also have a way to verify that someones actually owns this ssh key (i.e. keysigning in person). We already see from which account a change came from, if someones github account gets compromised, the attacker might as well just upload a new ssh key. There are a lot of cases in practice already where we amend commits from contributors or rebase on their behalf, so signatures get removed already.
It would be more interesting if we had signatures for merging pull request, but since we use exclusively the "merge" button for that, it will be always the github signing key anyway. Which brings me back to my initial point, we need to trust github and that our users don't loose control over their account.
