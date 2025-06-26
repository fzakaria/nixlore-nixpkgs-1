From: "earldouglas" <earldouglas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mp3blaster: fix build on darwin
Date: Thu, 26 Jun 2025 18:00:15 +0000
Message-ID: <420260.rc2169616238@nixpkgs.nixlore.dev>
In-Reply-To: <420260.patch.b0c205a093ec@nixpkgs.nixlore.dev>
References: <420260@nixpkgs.nixlore.dev> <420260.patch.b0c205a093ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420260#discussion_r2169616238
X-GitHub-Login: earldouglas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mp3blaster/package.nix b/pkgs/by-name/mp/mp3blaster/package.nix
> @@ -8,15 +8,15 @@
> [...]
>    version = "3.2.6";
>  
>    src = fetchFromGitHub {
>      owner = "stragulus";
>      repo = "mp3blaster";
> -    rev = "v${version}";
> -    sha256 = "0pzwml3yhysn8vyffw9q9p9rs8gixqkmg4n715vm23ib6wxbliqs";
> +    tag = "v${finalAttrs.version}";

I've seen this pattern a few times now, but I don't understand it.  If the version comes from `finalAttrs`, then isn't the `version` variable up on line 13 unused?  I don't quite follow how passing a function to `mkDerivation` works, or where `finalAttrs` comes from.

Based on the explanation [here](https://ryantm.github.io/nixpkgs/stdenv/stdenv/#mkderivation-recursive-attributes), I think `finalAttrs.version` references whatever value is set on line 13, but I'm not sure.
