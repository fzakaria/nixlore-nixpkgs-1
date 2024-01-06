From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linenoise: 1.0.10 -> 1.0-34-g93b2db9
Date: Sat, 06 Jan 2024 02:34:56 +0000
Message-ID: <276618.rc1443568135@nixpkgs.nixlore.dev>
In-Reply-To: <276618.patch.f24dc6400176@nixpkgs.nixlore.dev>
References: <276618@nixpkgs.nixlore.dev> <276618.patch.f24dc6400176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276618#discussion_r1443568135
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/linenoise/default.nix b/pkgs/development/libraries/linenoise/default.nix
> @@ -1,29 +1,48 @@
> [...]
>    '';
>  
>    meta = {
>      homepage = "https://github.com/antirez/linenoise";
>      description = "A minimal, zero-config, BSD licensed, readline replacement";
> -    maintainers = with lib.maintainers; [ fstamour ];
> +    maintainers = with lib.maintainers; [ fstamour remexre ];
>      platforms = lib.platforms.unix;

if this is supposed to build on darwin mark darwin as broken since the build currently fails in ci, if it is only supposed to build on linux set platforms to linux and if it's supposed to build on all unix-like platforms except for darwin set `badPlatforms = lib.platforms.darwin;`
