From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] centerpiece: fix for x11
Date: Wed, 26 Jun 2024 18:31:26 +0000
Message-ID: <322553.rc1655351515@nixpkgs.nixlore.dev>
In-Reply-To: <322553.patch.182f5c5f5c79@nixpkgs.nixlore.dev>
References: <322553@nixpkgs.nixlore.dev> <322553.patch.182f5c5f5c79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322553#discussion_r1655351515
X-GitHub-Login: JohnRTitor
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

Why can we not add these to build inputs?
