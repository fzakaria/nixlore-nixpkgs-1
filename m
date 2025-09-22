From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchgit: add git signature verification
Date: Mon, 22 Sep 2025 20:35:12 +0000
Message-ID: <330457.rc2370243693@nixpkgs.nixlore.dev>
In-Reply-To: <330457.patch.075850d3be5d@nixpkgs.nixlore.dev>
References: <330457@nixpkgs.nixlore.dev> <330457.patch.075850d3be5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330457#discussion_r2370243693
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgit/default.nix b/pkgs/build-support/fetchgit/default.nix
> @@ -108,89 +112,114 @@ lib.makeOverridable (
> [...]
> -
> -        # git-sparse-checkout(1) says:
> -        # > When the --stdin option is provided, the directories or patterns are read
> -        # > from standard in as a newline-delimited list instead of from the arguments.
> -        sparseCheckout = builtins.concatStringsSep "\n" sparseCheckout;
> -
> +    if verifyCommit || verifyTag then
> +      verifySignature {

I think there should be documentation, probably here but definitely somewhere in these changes, to explain the need for the two-step verification. Something like the explanation at https://github.com/NixOS/nixpkgs/pull/330457#discussion_r1871014666 (notwithstanding my overall review comment) needs to be included in the repository itself, rather than needing someone to go looking for it in the PR discussions.
