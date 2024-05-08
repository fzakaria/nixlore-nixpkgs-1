From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] pnpm.fetchDeps: init
Date: Wed, 08 May 2024 21:07:30 +0000
Message-ID: <290715.rc1594683842@nixpkgs.nixlore.dev>
In-Reply-To: <290715.rc1590732956@nixpkgs.nixlore.dev>
References: <290715@nixpkgs.nixlore.dev> <290715.rc1590732956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290715#discussion_r1594683842
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10136,6 +10136,9 @@ with pkgs;
>  
>    importNpmLock = callPackages ../build-support/node/import-npm-lock { };
>  
> +  inherit (callPackages ../build-support/node/fetch-pnpm-deps { })
> +    fetchPnpmDeps1 fetchPnpmDeps2;

While I agree with this, I think this would be a bit out of scope for this PR. Ideally we would promote pnpm to a standalone package (outside `nodePackages`) similar to `yarn` and provide some kind of `pnpmVersions` scope.
