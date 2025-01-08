From: "majiru" <majiru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rc-9front: introduce package tests & do not assume /usr/bin/env and import from coreutils
Date: Wed, 08 Jan 2025 07:58:57 +0000
Message-ID: <279676.rc1906660814@nixpkgs.nixlore.dev>
In-Reply-To: <279676.rc1906577109@nixpkgs.nixlore.dev>
References: <279676@nixpkgs.nixlore.dev> <279676.rc1906577109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279676#discussion_r1906660814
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

I would prefer to fail loudly if this script changed upstream and an explicit patch seemed to be the best way to do it. I don't feel confident that if we did a substitute on "path=" that it would survive a refactor of rcmain.unix upstream and continue doing the right thing. That's a bit of personal preference though, I would rather it fail and require a change if the script changed at all vs hoping that whatever it changes to still would work with an ad-hoc find and replace.
