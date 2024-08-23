From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scala-next: Init at 3.5.1
Date: Fri, 23 Aug 2024 11:57:52 +0000
Message-ID: <336735.rc1728855359@nixpkgs.nixlore.dev>
In-Reply-To: <336735.patch.a03eab619f78@nixpkgs.nixlore.dev>
References: <336735@nixpkgs.nixlore.dev> <336735.patch.a03eab619f78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336735#discussion_r1728855359
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/scala/bare.nix b/pkgs/development/compilers/scala/bare.nix
> @@ -1,15 +1,25 @@
> [...]
> +  fetchurl,
> +  makeWrapper,
> +  jre,
> +  ncurses,
> +}:
>  
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation (finalAttrs: rec {

If using `finalAttrs` we shouldn't need to use the `rec` keyword.
