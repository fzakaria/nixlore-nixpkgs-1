From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] parabolic: 2024.5.0 -> 2025.1.4
Date: Sat, 01 Feb 2025 20:55:44 +0000
Message-ID: <378350.rc1938344263@nixpkgs.nixlore.dev>
In-Reply-To: <378350.patch.40e2d8c24ed0@nixpkgs.nixlore.dev>
References: <378350@nixpkgs.nixlore.dev> <378350.patch.40e2d8c24ed0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378350#discussion_r1938344263
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/parabolic/package.nix b/pkgs/by-name/pa/parabolic/package.nix
> @@ -1,77 +1,125 @@
> [...]
> -    blueprint-compiler
> +  cmakeFlags = [
> +    (lib.cmakeFeature "UI_PLATFORM" (if !useQtInterface then "gnome" else "qt"))
>    ];
>  
> -  buildInputs = [ gtk4 libadwaita ];
> +  preFixup =
> +    (if !useQtInterface then "gappsWrapperArgs" else "qtWrapperArgs")

and here
