From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mullvad-browser: add macos support
Date: Fri, 26 Jan 2024 19:34:36 +0000
Message-ID: <283874.rc1468071222@nixpkgs.nixlore.dev>
In-Reply-To: <283874.r1846410872@nixpkgs.nixlore.dev>
References: <283874@nixpkgs.nixlore.dev> <283874.r1846410872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283874#discussion_r1468071222
X-GitHub-Login: felschr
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

What about the other mirrors that were used for the linux package?
I think they should also all distribute the macOS package.

Perhaps we should streamline the source urls this into a function for all platforms.
