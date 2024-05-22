From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] pnpm.fetchDeps: init
Date: Wed, 22 May 2024 13:53:54 +0000
Message-ID: <290715.rc1610007445@nixpkgs.nixlore.dev>
In-Reply-To: <290715.rc1605894813@nixpkgs.nixlore.dev>
References: <290715@nixpkgs.nixlore.dev> <290715.rc1605894813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290715#discussion_r1610007445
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

You could also define the `mkFetchPnpmDeps` function in a separate file near `pnpm/generic.nix` IMO.
