From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wezterm: unbundle vendored libraries
Date: Fri, 03 Jan 2025 02:04:24 +0000
Message-ID: <370353.rc1901417715@nixpkgs.nixlore.dev>
In-Reply-To: <370353.patch.306cf783ecb3@nixpkgs.nixlore.dev>
References: <370353@nixpkgs.nixlore.dev> <370353.patch.306cf783ecb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370353#discussion_r1901417715
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/wezterm/default.nix b/pkgs/applications/terminal-emulators/wezterm/default.nix
> @@ -34,24 +36,15 @@ rustPlatform.buildRustPackage rec {
> [...]
> -      excludes = [ "deps/freetype/libpng/AUTHORS" ];
> -      hash = "sha256-zW/oUo2EGcnsxAfbbbhTKGui/lwCqovyrvUnylfRQzc=";
> -    })
> -  ];
> +  prePatch = ''
> +    tar -xf ${freetype.src} --strip-components=1 -C deps/freetype/freetype2
> +    tar -xf ${libpng.src} --strip-components=1 -C deps/freetype/libpng
> +    tar -xf ${zlib.src} --strip-components=1 -C deps/freetype/zlib

https://github.com/wez/wezterm/tree/main/deps/freetype seems to be not updated that often
