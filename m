From: "kalekseev" <kalekseev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] playwright: package with buildNpmPackage
Date: Sun, 02 Jun 2024 14:03:36 +0000
Message-ID: <302759.rc1623430180@nixpkgs.nixlore.dev>
In-Reply-To: <302759.rc1584700163@nixpkgs.nixlore.dev>
References: <302759@nixpkgs.nixlore.dev> <302759.rc1584700163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302759#discussion_r1623430180
X-GitHub-Login: kalekseev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11943,10 +11943,9 @@ with pkgs;
>  
>    playbar2 = libsForQt5.callPackage ../applications/audio/playbar2 { };
>  
> -  playwright = with python3Packages; toPythonApplication playwright;
> +  playwright = (callPackage ../development/web/playwright/driver.nix { }).playwright;

Reverted the change. I think playwright-driver should be renamed into `playwright-core` and `playwright` should point at `@playwright/test`. Better to do in next PR.
