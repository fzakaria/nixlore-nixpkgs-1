From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.mlx: upgrade and fix build
Date: Mon, 23 Dec 2024 08:28:25 +0000
Message-ID: <367011.rc1895409106@nixpkgs.nixlore.dev>
In-Reply-To: <367011.patch.1e27420d4e76@nixpkgs.nixlore.dev>
References: <367011@nixpkgs.nixlore.dev> <367011.patch.1e27420d4e76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367011#discussion_r1895409106
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prrte/package.nix b/pkgs/by-name/pr/prrte/package.nix
> @@ -75,6 +75,6 @@ stdenv.mkDerivation rec {
>      homepage = "https://docs.prrte.org/";
>      license = lib.licenses.bsd3;
>      maintainers = with lib.maintainers; [ markuskowa ];
> -    platforms = lib.platforms.linux;
> +    platforms = lib.platforms.unix;

I once heard someone saying that `platforms.unix` includes BSD, which is not necessarily a supported platform :). However, for most practical purposes, this is the same, as Hydra doesn't build for BSD ;). Just noting it here for you so you'd know for next time. Don't worry this is not a blocker for the PR.
