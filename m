From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] llvmPackages_{12,13,14,15,16,17,18,19,git}: commonify patches
Date: Mon, 12 Aug 2024 20:21:10 +0000
Message-ID: <333521.rc1714323926@nixpkgs.nixlore.dev>
In-Reply-To: <333521.rc1714314986@nixpkgs.nixlore.dev>
References: <333521@nixpkgs.nixlore.dev> <333521.rc1714314986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333521#discussion_r1714323926
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/default.nix b/pkgs/development/compilers/llvm/common/default.nix
> @@ -74,7 +74,98 @@ let
>        p:
>        builtins.path {
>          name = builtins.baseNameOf p;
> -        path = "${metadata.versionDir}/${p}";
> +        path =

Maybe but there's conditional patches and some patches are the same between versions while having different siblings. I was thinking of doing an attr set and have it work like a table but I found it to be simpler to do it this way.

I was thinking of doing a PR to clean up the common default.nix so it wouldn't be as sloppy. Probably in that one, I could have an attr set of versions and values which could be a string or null which then matches into figuring out where that patch will be.
