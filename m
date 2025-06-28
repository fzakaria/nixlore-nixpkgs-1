From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mp3blaster: fix build on darwin
Date: Sat, 28 Jun 2025 15:09:17 +0000
Message-ID: <420260.rc2173329485@nixpkgs.nixlore.dev>
In-Reply-To: <420260.rc2169616238@nixpkgs.nixlore.dev>
References: <420260@nixpkgs.nixlore.dev> <420260.rc2169616238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420260#discussion_r2173329485
X-GitHub-Login: sikmir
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

> Based on the explanation [here](https://ryantm.github.io/nixpkgs/stdenv/stdenv/#mkderivation-recursive-attributes), I think `finalAttrs.version` references whatever value is set on line 13

Yes
