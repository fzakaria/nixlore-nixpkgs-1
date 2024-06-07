From: "pmiddend" <pmiddend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quake3e: fix compiling for aarch64
Date: Fri, 07 Jun 2024 08:27:31 +0000
Message-ID: <317849.rc1630838454@nixpkgs.nixlore.dev>
In-Reply-To: <317849.rc1630670675@nixpkgs.nixlore.dev>
References: <317849@nixpkgs.nixlore.dev> <317849.rc1630670675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317849#discussion_r1630838454
X-GitHub-Login: pmiddend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/quake3/quake3e/default.nix b/pkgs/games/quake3/quake3e/default.nix
> @@ -15,7 +15,11 @@
>  , copyDesktopItems
>  , makeDesktopItem
>  }:
> -
> +let
> +  arch =
> +    /**/ if stdenv.hostPlatform.isx86_64 then "x64"

Ah, seems so. Okay then
