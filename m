From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] pnpm.fetchDeps: init
Date: Mon, 06 May 2024 09:04:56 +0000
Message-ID: <290715.rc1590732956@nixpkgs.nixlore.dev>
In-Reply-To: <290715.patch.b69250022976@nixpkgs.nixlore.dev>
References: <290715@nixpkgs.nixlore.dev> <290715.patch.b69250022976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290715#discussion_r1590732956
X-GitHub-Login: doronbehar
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

I was thinking about it, and it'd be very nice if `pnpm` versions were available here - this would invite people to play with them, and they would find out these `pnpm` versions exist, only if they would come up in `nix search`. Perhaps another approach would be to define `pnpm8` and `pnpm9` attributes, and each will have a `pnpm${v}.fetchDeps` attribute.
