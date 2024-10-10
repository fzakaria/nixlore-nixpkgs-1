From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minetest: add mainProgram and conditional test builds
Date: Thu, 10 Oct 2024 19:04:17 +0000
Message-ID: <347747.rc1795953951@nixpkgs.nixlore.dev>
In-Reply-To: <347747.patch.7c010c25e520@nixpkgs.nixlore.dev>
References: <347747@nixpkgs.nixlore.dev> <347747.patch.7c010c25e520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347747#discussion_r1795953951
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/minetest/default.nix b/pkgs/games/minetest/default.nix
> @@ -90,8 +91,10 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      gmp
>      libspatialindex
> -  ] ++ lib.optional (lib.meta.availableOn stdenv.hostPlatform luajit) luajit
> -    ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +  ] ++ lib.optionals (lib.meta.availableOn stdenv.hostPlatform luajit) [
> +    luajit
> +  ]
> +  ++ lib.optionals stdenv.hostPlatform.isDarwin [

This change is not needed. The condition is on the availability of luajit, it's not like we are going to add anything else to the list other than luajit itself
