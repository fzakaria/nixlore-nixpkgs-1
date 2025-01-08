From: "majiru" <majiru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rc-9front: introduce package tests & do not assume /usr/bin/env and import from coreutils
Date: Wed, 08 Jan 2025 08:21:46 +0000
Message-ID: <279676.rc1906717640@nixpkgs.nixlore.dev>
In-Reply-To: <279676.rc1906577109@nixpkgs.nixlore.dev>
References: <279676@nixpkgs.nixlore.dev> <279676.rc1906577109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279676#discussion_r1906717640
X-GitHub-Login: majiru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rc/rc-9front/package.nix b/pkgs/by-name/rc/rc-9front/package.nix
> @@ -25,7 +31,12 @@ stdenv.mkDerivation {
>      installShellFiles
>    ];
>    enableParallelBuilding = true;
> -  patches = [ ./path.patch ];
> +  patches = [
> +    (substituteAll {

Only if what we are replacing doesn't get moved somewhere else in the file that changes the semantics, and we ensure we include enough context in the source of what we substituting to prevent it from being conflated. My issue is that I don't think using substituteInPlace would capture enough context to prevent an issue in the future.
