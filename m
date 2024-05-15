From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] expect: Fix compilation on FreeBSD
Date: Wed, 15 May 2024 08:35:55 +0000
Message-ID: <311770.rc1601197153@nixpkgs.nixlore.dev>
In-Reply-To: <311770.patch.77ff1492aad9@nixpkgs.nixlore.dev>
References: <311770@nixpkgs.nixlore.dev> <311770.patch.77ff1492aad9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311770#discussion_r1601197153
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/expect/default.nix b/pkgs/tools/misc/expect/default.nix
> @@ -9,11 +9,12 @@ tcl.mkTclDerivation rec {
> [...]
>  
> -  patches = [
> +  patches = lib.optionals (!stdenv.isFreeBSD) [
>      (fetchpatch {
>        url = "https://raw.githubusercontent.com/buildroot/buildroot/c05e6aa361a4049eabd8b21eb64a34899ef83fc7/package/expect/0001-enable-cross-compilation.patch";
>        hash = "sha256-yyzE0Jjac5qaj7Svn4VpMiAqSNLYrw7VZbtFqgMVncs=";
>      })
> +  ] ++ [

Generally, conditionally-applied patches are bad news, but looking at the contents of this patch, it also looks like bad news, so I guess it's fine but I wonder if there's a better way we could do this…

If we are to make it conditional, could it at least be moved after the unconditional ones?
