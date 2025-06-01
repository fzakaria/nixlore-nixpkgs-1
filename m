From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jq: 1.7.1 -> 1.8.0, modernize
Date: Sun, 01 Jun 2025 11:44:35 +0000
Message-ID: <412888.rc2119055953@nixpkgs.nixlore.dev>
In-Reply-To: <412888.patch.c5c96d02b137@nixpkgs.nixlore.dev>
References: <412888@nixpkgs.nixlore.dev> <412888.patch.c5c96d02b137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412888#discussion_r2119055953
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jq/jq/package.nix b/pkgs/by-name/jq/jq/package.nix
> @@ -106,23 +82,35 @@ stdenv.mkDerivation rec {
>    doInstallCheck = true;
>    installCheckTarget = "check";
>  
> +  preInstallCheck = ''
> +    export TZDIR="${tzdata}/share/zoneinfo"

I am *hoping* `tzdata` can be used as part of stdenv bootstrap.
