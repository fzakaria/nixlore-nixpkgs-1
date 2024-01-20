From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cosmic-term: unstable-2023-12-26 -> 0-unstable-2024-01-19
Date: Sat, 20 Jan 2024 19:01:49 +0000
Message-ID: <281864.rc1460612937@nixpkgs.nixlore.dev>
In-Reply-To: <281864.rc1460548715@nixpkgs.nixlore.dev>
References: <281864@nixpkgs.nixlore.dev> <281864.rc1460548715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281864#discussion_r1460612937
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-term/package.nix b/pkgs/by-name/co/cosmic-term/package.nix
> @@ -71,23 +59,34 @@ rustPlatform.buildRustPackage rec {
> [...]
>    # LD_LIBRARY_PATH can be removed once tiny-xlib is bumped above 0.2.2
>    postInstall = ''
>      wrapProgram "$out/bin/${pname}" \
>        --suffix XDG_DATA_DIRS : "${cosmic-icons}/share" \
> -      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ xorg.libX11 xorg.libXcursor xorg.libXrandr xorg.libXi wayland libxkbcommon ]}
> +      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [
> +        libxkbcommon mesa.drivers vulkan-loader xorg.libX11 xorg.libXcursor xorg.libXi xorg.libXrandr
> +      ]}

Wasn't it like this before previously?
