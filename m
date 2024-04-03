From: "wackbyte" <wackbyte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tetrio-desktop: use nixpkgs electron
Date: Wed, 03 Apr 2024 17:42:43 +0000
Message-ID: <300166.rc1550197286@nixpkgs.nixlore.dev>
In-Reply-To: <300166.patch.96da6f53e02e@nixpkgs.nixlore.dev>
References: <300166@nixpkgs.nixlore.dev> <300166.patch.96da6f53e02e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300166#discussion_r1550197286
X-GitHub-Login: wackbyte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/tetrio-desktop/package.nix b/pkgs/by-name/te/tetrio-desktop/package.nix
> @@ -40,45 +24,39 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      ];
> +    in
> +    ''
> +      makeShellWrapper '${lib.getExe electron}' $out/bin/tetrio \
> +        --prefix LD_LIBRARY_PATH : ${addOpenGLRunpath.driverLink}/lib:${libPath} \
> +        --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}}" \
> +        --add-flags $out/share/TETR.IO/app.asar
> +    '';

Audio works without `libpulseaudio`, so it can be removed from here and the inputs :)
