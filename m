From: "flandweber" <flandweber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchgit: add git signature verification
Date: Sat, 09 Nov 2024 20:20:27 +0000
Message-ID: <330457.rc1835514322@nixpkgs.nixlore.dev>
In-Reply-To: <330457.rc1826882716@nixpkgs.nixlore.dev>
References: <330457@nixpkgs.nixlore.dev> <330457.rc1826882716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330457#discussion_r1835514322
X-GitHub-Login: flandweber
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

I agree this is terrible.
