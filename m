From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rc-9front: introduce package tests & do not assume /usr/bin/env and import from coreutils
Date: Wed, 08 Jan 2025 08:37:55 +0000
Message-ID: <279676.rc1906766894@nixpkgs.nixlore.dev>
In-Reply-To: <279676.rc1906577109@nixpkgs.nixlore.dev>
References: <279676@nixpkgs.nixlore.dev> <279676.rc1906577109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279676#discussion_r1906766894
X-GitHub-Login: GaetanLepage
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

This is robust and will fail if upstream changes their implementation.
I think that we're good, thanks !
