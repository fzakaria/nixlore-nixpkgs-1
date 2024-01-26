From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mullvad-browser: add macos support
Date: Fri, 26 Jan 2024 23:59:14 +0000
Message-ID: <283874.rc1468248586@nixpkgs.nixlore.dev>
In-Reply-To: <283874.rc1468071222@nixpkgs.nixlore.dev>
References: <283874@nixpkgs.nixlore.dev> <283874.rc1468071222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283874#discussion_r1468248586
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

I'm not entirely sure about the use of `stdenv` here as that would probably mean `sources` can't be evaluated on any platform anymore. Just to go sure, instead of relying on `stdenv` perhaps just turn it into a function:

```nix
mkUrls = platform: extension: [
  "https://cdn.mullvad.net/browser/${version}/mullvad-browser-${platform}-${version}.${extension}"
  "https://github.com/mullvad/mullvad-browser/releases/download/${version}/mullvad-browser-${platform}-${version}.${extension}"
  "https://archive.torproject.org/tor-package-archive/mullvadbrowser/${version}/mullvad-browser-${platform}-${version}.${extension}"
  "https://dist.torproject.org/mullvadbrowser/${version}/mullvad-browser-${platform}-${version}.${extension}"
  "https://tor.eff.org/dist/mullvadbrowser/${version}/mullvad-browser-${platform}-${version}.${extension}"
  "https://tor.calyxinstitute.org/dist/mullvadbrowser/${version}/mullvad-browser-${platform}-${version}.${extension}"
];
```
