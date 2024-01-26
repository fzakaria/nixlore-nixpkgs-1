From: "heywoodlh" <heywoodlh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mullvad-browser: add macos support
Date: Fri, 26 Jan 2024 23:07:45 +0000
Message-ID: <283874.rc1468226947@nixpkgs.nixlore.dev>
In-Reply-To: <283874.rc1468071222@nixpkgs.nixlore.dev>
References: <283874@nixpkgs.nixlore.dev> <283874.rc1468071222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283874#discussion_r1468226947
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

Does this solution seem sensible? https://github.com/NixOS/nixpkgs/pull/283874/commits/fa7ff3c54ae65c205b4e03ee43fe0890640f2005#diff-1bd78721e31ae529d71193e63f92f114354272ba99d60406026dbfb41799b27aR97-R109

Not sure how this will impact/cooperate with the tor browser update.nix
