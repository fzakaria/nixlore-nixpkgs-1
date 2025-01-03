From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wezterm: unbundle vendored libraries
Date: Fri, 03 Jan 2025 08:50:10 +0000
Message-ID: <370353.rc1901577239@nixpkgs.nixlore.dev>
In-Reply-To: <370353.rc1901281672@nixpkgs.nixlore.dev>
References: <370353@nixpkgs.nixlore.dev> <370353.rc1901281672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370353#discussion_r1901577239
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/wezterm/default.nix b/pkgs/applications/terminal-emulators/wezterm/default.nix
> @@ -34,24 +36,15 @@ rustPlatform.buildRustPackage rec {
> [...]
> -    })
> -  ];
> +  prePatch = ''
> +    tar -xf ${freetype.src} --strip-components=1 -C deps/freetype/freetype2
> +    tar -xf ${libpng.src} --strip-components=1 -C deps/freetype/libpng
> +    tar -xf ${zlib.src} --strip-components=1 -C deps/freetype/zlib
> +    tar -xf ${harfbuzz.src} --strip-components=1 -C deps/harfbuzz/harfbuzz
> +  '';

I have zero experience in Rust to do so, but yes this would be the correct approach.
