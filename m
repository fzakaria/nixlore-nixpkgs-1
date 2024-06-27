From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] centerpiece: fix for x11
Date: Thu, 27 Jun 2024 14:04:30 +0000
Message-ID: <322553.rc1657203030@nixpkgs.nixlore.dev>
In-Reply-To: <322553.rc1655351515@nixpkgs.nixlore.dev>
References: <322553@nixpkgs.nixlore.dev> <322553.rc1655351515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322553#discussion_r1657203030
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ce/centerpiece/package.nix b/pkgs/by-name/ce/centerpiece/package.nix
> @@ -35,12 +36,18 @@ rustPlatform.buildRustPackage rec {
> [...]
>          wayland
>        ]
> +      ++ lib.optionals enableX11 (with xorg; [
> +        libX11
> +        libXcursor
> +        libXi
> +        libXrandr
> +      ]))

Done
