From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] sile: 0.14.17 -> 0.15.5
Date: Mon, 04 Nov 2024 11:27:32 +0000
Message-ID: <353607.rc1827582747@nixpkgs.nixlore.dev>
In-Reply-To: <353607.rc1827543760@nixpkgs.nixlore.dev>
References: <353607@nixpkgs.nixlore.dev> <353607.rc1827543760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353607#discussion_r1827582747
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/sile/package.nix b/pkgs/by-name/si/sile/package.nix
> @@ -0,0 +1,181 @@
> +{
> +  lib,
> +  stdenv,
> +  fetchzip,

> I'm a bit puzzled what the issue with ZST is here and why my version was tripping up. It seems to work fine [in the Libertinus font package](https://github.com/NixOS/nixpkgs/blob/master/pkgs/data/fonts/libertinus/default.nix?rgh-link-date=2024-11-04T11%3A17%3A44Z).

I know, unpacking zst tarballs is pretty much supported in Nixpkgs. The problem I experienced was with the `fetchCargoTarball` function that did not know how to handle those zst tarballs, giving out unclear errors..
