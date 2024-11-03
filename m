From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchgit: add git signature verification
Date: Sun, 03 Nov 2024 01:10:41 +0000
Message-ID: <330457.rc1826882716@nixpkgs.nixlore.dev>
In-Reply-To: <330457.patch.075850d3be5d@nixpkgs.nixlore.dev>
References: <330457@nixpkgs.nixlore.dev> <330457.patch.075850d3be5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330457#discussion_r1826882716
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgit/default.nix b/pkgs/build-support/fetchgit/default.nix
> @@ -87,6 +92,16 @@ stdenvNoCC.mkDerivation {
> [...]
> +  NIX_PREFETCH_GIT_CHECKOUT_HOOK = if verifyTag then ''
> +    case "$rev" in
> +      refs/tags/*)
> +        clean_git -C "$dir" fetch origin "$rev:$rev";;
> +      *)
> +        clean_git -C "$dir" fetch origin "refs/tags/$rev:refs/tags/$rev";;
> +    esac
> +    '' else null;

I hate this assumption that a rev is a tag in this case, but I don't want to block the PR on adding a `tag` attribute to the function as a way of making the user clarify their inputs. There are a lot of these sort of assumptions (both directions) in nixpkgs.
