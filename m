From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] pnpm.fetchDeps: init
Date: Wed, 22 May 2024 13:50:49 +0000
Message-ID: <290715.rc1610002195@nixpkgs.nixlore.dev>
In-Reply-To: <290715.rc1605894813@nixpkgs.nixlore.dev>
References: <290715@nixpkgs.nixlore.dev> <290715.rc1605894813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290715#discussion_r1610002195
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10080,6 +10080,9 @@ with pkgs;
>  
>    importNpmLock = callPackages ../build-support/node/import-npm-lock { };
>  
> +  inherit (callPackages ../build-support/node/fetch-pnpm-deps { })
> +    mkFetchPnpmDeps;

> mkFetchPnpmDeps is probably not very useful in the top-level, yes. I wasn't sure where to put it, because it seems like build helpers usually go into `pkgs/build-support`, but I didn't think `pnpm` itself should be in there?
> 
> So either I move the `fetchDeps` function into `pkgs/development/tools/pnpm` or I move `pnpm` alongside `fetchDeps` to `pkgs/build-support/node/pnpm`

Oh I think I understand, you import `mkFetchPnpmDeps` in `pnpm/generic.nix`... I think the simplest thing would be to not even define `mkFetchPnpmDeps`, and put the contents of this function in the `passthru` of `pnpm/generic.nix`.
