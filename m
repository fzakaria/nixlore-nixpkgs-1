From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] pnpm.fetchDeps: init
Date: Sun, 05 May 2024 13:05:06 +0000
Message-ID: <290715.rc1590310562@nixpkgs.nixlore.dev>
In-Reply-To: <290715.rc1590278401@nixpkgs.nixlore.dev>
References: <290715@nixpkgs.nixlore.dev> <290715.rc1590278401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290715#discussion_r1590310562
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10138,6 +10138,9 @@ with pkgs;
>  
>    importNpmLock = callPackages ../build-support/node/import-npm-lock { };
>  
> +  inherit (callPackages ../build-support/node/fetch-pnpm-deps { })
> +    fetchPnpmDeps_7_0 fetchPnpmDeps_6_0;

> I think setting a default might cause breakages down the line if we ever need to drop an older version (like when it has a security vulnerability).
> 
> I have used 6_0 for now, as all packages use the 6.0 lock file format. We can probably use 7_0 too, but I thought this has the least likelihood of breakages

OK I see. It'd be nice perhaps to explain in a comment that we don't consider any lock file format as the "default" or "standard" or "most common" format, hence we don't set a default.
