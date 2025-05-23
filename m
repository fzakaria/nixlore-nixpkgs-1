From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zoom-us: allow to select xdg-desktop-portal packages
Date: Fri, 23 May 2025 15:24:12 +0000
Message-ID: <403064.rc2104825703@nixpkgs.nixlore.dev>
In-Reply-To: <403064.patch.3d01f3bfe8ec@nixpkgs.nixlore.dev>
References: <403064@nixpkgs.nixlore.dev> <403064.patch.3d01f3bfe8ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403064#discussion_r2104825703
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zo/zoom-us/package.nix b/pkgs/by-name/zo/zoom-us/package.nix
> @@ -179,17 +222,19 @@ let
> [...]
> -      pkgs.xdg-desktop-portal-xapp
> -    ];
> +    ]
> +    ++ lib.optional hyprlandXdgDesktopPortalSupport pkgs.xdg-desktop-portal-hyprland
> +    ++ lib.optional wlrXdgDesktopPortalSupport pkgs.xdg-desktop-portal-wlr
> +    ++ lib.optional xappXdgDesktopPortalSupport pkgs.xdg-desktop-portal-xapp
> +    ++ targetPkgs pkgs
> +    ++ targetPkgsFixed;

This double-adds packages, since by default `targetPkgs` returns whatever's in `targetPkgsFixed`. Suggest making `targetPkgs` return back to `pkgs: []`.
