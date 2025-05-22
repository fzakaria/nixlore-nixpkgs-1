From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zoom-us: allow to select xdg-desktop-portal packages
Date: Thu, 22 May 2025 14:54:05 +0000
Message-ID: <403064.rc2102771250@nixpkgs.nixlore.dev>
In-Reply-To: <403064.rc2101869227@nixpkgs.nixlore.dev>
References: <403064@nixpkgs.nixlore.dev> <403064.rc2101869227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403064#discussion_r2102771250
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zo/zoom-us/package.nix b/pkgs/by-name/zo/zoom-us/package.nix
> @@ -122,6 +160,20 @@ let
>  
>    linuxGetDependencies =
>      pkgs:
> +    let
> +      xdgDesktopPortalPkgs =
> +        (lib.optionals xdgDesktopPortalSupport [ pkgs.xdg-desktop-portal ])

If it works to omit parentheses, please do so. I end up using `lib.optionals` entirely due to writing myself bugs -- or finding bugs that others wrote -- due to either having a nested list or a non-nested list. There's a discourse thread [on the subject](https://discourse.nixos.org/t/lib-optional-considered-harmful/7081). 

However, I'd never block a PR on it, and if you like it better the other way, I'm not opposed to putting it that way.
