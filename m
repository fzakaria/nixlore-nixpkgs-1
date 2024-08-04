From: "flandweber" <flandweber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchgit: add git signature verification
Date: Sun, 04 Aug 2024 20:47:19 +0000
Message-ID: <330457.rc1703391175@nixpkgs.nixlore.dev>
In-Reply-To: <330457.patch.075850d3be5d@nixpkgs.nixlore.dev>
References: <330457@nixpkgs.nixlore.dev> <330457.patch.075850d3be5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330457#discussion_r1703391175
X-GitHub-Login: flandweber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgit/default.nix b/pkgs/build-support/fetchgit/default.nix
> @@ -94,6 +99,9 @@ stdenvNoCC.mkDerivation {
>      export HOME=$PWD
>    '';
>  
> +  # if verifyTag enabled assume rev to be a tag and include it in the .git directory
> +  NIX_PREFETCH_GIT_CHECKOUT_HOOK = if verifyTag then ''clean_git -C "$dir" fetch origin "refs/tags/$rev:refs/tags/$rev"'' else null;

This feels pretty hacky so I'd be glad for any ideas of how to improve this.
In my view it should be the default to include the passed reference/tag in the .git output, but changing this now would break backwards-reproducibility.
Maybe this could be an additionall `--fetch-tag` flag for nix-prefetch-git?
