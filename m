From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zoom-us: allow to select xdg-desktop-portal packages
Date: Thu, 22 May 2025 07:41:42 +0000
Message-ID: <403064.rc2101869227@nixpkgs.nixlore.dev>
In-Reply-To: <403064.patch.3d01f3bfe8ec@nixpkgs.nixlore.dev>
References: <403064@nixpkgs.nixlore.dev> <403064.patch.3d01f3bfe8ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403064#discussion_r2101869227
X-GitHub-Login: Yarny0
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

I thing we can use `lib.optional` (without `s`) here for most entries, and probably also omit parentheses.
