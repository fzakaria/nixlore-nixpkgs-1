From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-utils: unstable-2022-11-06 -> 1.2.0, resholve
Date: Sun, 04 Feb 2024 02:08:28 +0000
Message-ID: <285233.rc1477162959@nixpkgs.nixlore.dev>
In-Reply-To: <285233.patch.cee13123c01a@nixpkgs.nixlore.dev>
References: <285233@nixpkgs.nixlore.dev> <285233.patch.cee13123c01a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285233#discussion_r1477162959
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/xdg-utils/default.nix b/pkgs/tools/X11/xdg-utils/default.nix
> @@ -15,73 +16,233 @@ let
> [...]
> +        "qtxdg-mat"
> +      ];
> +      fix."/usr/bin/file" = true;
> +      keep = {
> +        "$KDE_SESSION_VERSION" = true;
> +        "$KTRADER" = true;
> +      };
> +    }

xdg-mime doesn't have a prologue, but it does eval both `kbuildsycoca*` and `cp`. 

(It also technically evals `$x/update-mime-database`, but that's in a loop so I'll call it out in ~degenerately-dynamic territory. Perhaps worth documenting, but probably not worth holding this up.)

I see references elsewhere to `${pkgs.libsForQt5.kservice}/bin/kbuildsycoca5` and `${pkgs.plasma5Packages.kservice}/bin/kbuildsycoca5`
