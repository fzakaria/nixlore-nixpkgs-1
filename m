From: "kiike" <kiike@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] basedpyright: 1.12.6 -> 1.13.1
Date: Mon, 01 Jul 2024 08:28:03 +0000
Message-ID: <320941.rc1660669116@nixpkgs.nixlore.dev>
In-Reply-To: <320941.patch.dcf6e3f5d480@nixpkgs.nixlore.dev>
References: <320941@nixpkgs.nixlore.dev> <320941.patch.dcf6e3f5d480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320941#discussion_r1660669116
X-GitHub-Login: kiike
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/basedpyright/package.nix b/pkgs/by-name/ba/basedpyright/package.nix
> @@ -75,7 +112,10 @@ buildNpmPackage rec {
>  
>    dontNpmBuild = true;
>  
> -  passthru.updateScript = ./update.sh;
> +  passthru = {
> +    updateScript = ./update.sh;
> +    tests.version = testers.testVersion { package = basedpyright; };

Nice!
