From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mullvad-browser: add macos support
Date: Sat, 27 Jan 2024 18:08:49 +0000
Message-ID: <283874.rc1468544299@nixpkgs.nixlore.dev>
In-Reply-To: <283874.rc1468103015@nixpkgs.nixlore.dev>
References: <283874@nixpkgs.nixlore.dev> <283874.rc1468103015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283874#discussion_r1468544299
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/mullvad-browser/default.nix b/pkgs/applications/networking/browsers/mullvad-browser/default.nix
> @@ -146,7 +170,12 @@ stdenv.mkDerivation rec {
>      categories = [ "Network" "WebBrowser" "Security" ];
>    })];
>  
> -  buildPhase = ''
> +  buildPhase = if stdenv.isDarwin then ''

> The other changes you point out in `buildPhase` -- in my mind -- wouldn't translate to MacOS (i.e. since MacOS apps are self-contained. [...] Would you like me to more fully investigate these and try to copy the same changes in the build?

If possible, it would be nice if `extraPrefs` also works on macOS. And then we could also set the `extensions.xpiState` & `noscript.firstRunRedirection` config values.
