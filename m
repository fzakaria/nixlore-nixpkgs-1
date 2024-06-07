From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Make NixOS/nixpkgs Flake pure
Date: Fri, 07 Jun 2024 02:31:28 +0000
Message-ID: <317772.rc1630550475@nixpkgs.nixlore.dev>
In-Reply-To: <317772.patch.d2adfad3bdb6@nixpkgs.nixlore.dev>
References: <317772@nixpkgs.nixlore.dev> <317772.patch.d2adfad3bdb6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317772#discussion_r1630550475
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
> @@ -55,6 +56,7 @@
>  let
>    release-lib = import ./release-lib.nix {
>      inherit supportedSystems scrubJobs nixpkgsArgs;
> +    packageSet = nixpkgs.legacyPackages.${system};

This intermediate commit is not correct because of this (which you're undoing again in the next commit).
