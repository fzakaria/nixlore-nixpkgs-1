From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] loopwm: 1.1.1 -> 1.2.0
Date: Sun, 19 Jan 2025 16:39:50 +0000
Message-ID: <371732.rc1921591172@nixpkgs.nixlore.dev>
In-Reply-To: <371732.rc1921582050@nixpkgs.nixlore.dev>
References: <371732@nixpkgs.nixlore.dev> <371732.rc1921582050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371732#discussion_r1921591172
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/loopwm/package.nix b/pkgs/by-name/lo/loopwm/package.nix
> @@ -7,11 +7,11 @@
> [...]
> -  version = "1.1.1";
> +  version = "1.2.0";
>  
>    src = fetchurl {
>      url = "https://github.com/MrKai77/Loop/releases/download/${finalAttrs.version}/Loop.zip";
> -    hash = "sha256-eF8B4rmkyTtT0vWTcjdaNaWCHWSlPfS4uVV29L+wXiM=";
> +    hash = "sha256-MofFucp/GUquU7Bx4gePIWSSrAqFUf0q59IM8MgJIPs=";
>    };

Do you mean fetching the source and compile it?

It needs to be signed, and we have a very old Swift version here on nixpkgs, not sure it will work (not to mention the xcrun replacement that tends to break quite often...).
The best solution imho is to fetch the pre-compiled (and signed) app and installed directly.

Update: forgot also to mention the most important reason, we can't resort to Xcode to compile macOS apps because of its strict licensing.
