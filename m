From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jq: 1.7.1 -> 1.8.0, modernize
Date: Sun, 01 Jun 2025 20:37:20 +0000
Message-ID: <412888.rc2119571098@nixpkgs.nixlore.dev>
In-Reply-To: <412888.rc2119496670@nixpkgs.nixlore.dev>
References: <412888@nixpkgs.nixlore.dev> <412888.rc2119496670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412888#discussion_r2119571098
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jq/jq/package.nix b/pkgs/by-name/jq/jq/package.nix
> @@ -106,23 +87,35 @@ stdenv.mkDerivation rec {
>    doInstallCheck = true;
>    installCheckTarget = "check";
>  
> +  preInstallCheck = ''
> +    export TZDIR="${tzdata}/share/zoneinfo"

Indeed this fixes musl. It did always work on llvm. And in most cases, if both musl (no glibc) and llvm passes, darwin has good chances of working too. But i cant test that build...
