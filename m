From: "heywoodlh" <heywoodlh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mullvad-browser: add macos support
Date: Sat, 27 Jan 2024 17:59:33 +0000
Message-ID: <283874.rc1468543177@nixpkgs.nixlore.dev>
In-Reply-To: <283874.rc1468071222@nixpkgs.nixlore.dev>
References: <283874@nixpkgs.nixlore.dev> <283874.rc1468071222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283874#discussion_r1468543177
X-GitHub-Login: heywoodlh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/mullvad-browser/default.nix b/pkgs/applications/networking/browsers/mullvad-browser/default.nix
> @@ -88,10 +89,20 @@ let
> [...]
>        ++ lib.optionals mediaSupport [ ffmpeg ]
> -  );
> +  ) else "";
>  
>    version = "13.0.9";
>  
> +  # MacOS sources
> +  darwinSource = "https://cdn.mullvad.net/browser/${version}/mullvad-browser-macos-${version}.dmg";

Does this work?
https://github.com/NixOS/nixpkgs/blob/46c2609eba835c898d23e3f06097e4b1cdf7c941/pkgs/applications/networking/browsers/mullvad-browser/default.nix#L97-L119
