From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] pnpm.fetchDeps: init
Date: Sun, 05 May 2024 21:21:48 +0000
Message-ID: <290715.rc1590417414@nixpkgs.nixlore.dev>
In-Reply-To: <290715.rc1590278401@nixpkgs.nixlore.dev>
References: <290715@nixpkgs.nixlore.dev> <290715.rc1590278401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290715#discussion_r1590417414
X-GitHub-Login: Scrumplex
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

I have changed the function names again. Instead of reflecting the latest supported lockfile version, it's not just a number that will be incremented when needed. We can't use `pnpm 9.0.6` for projects that define `8.x.x` in their `package.json`
