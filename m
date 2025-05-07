From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-cursor: allow commandLineArgs to be set
Date: Wed, 07 May 2025 18:20:10 +0000
Message-ID: <405004.rc2078236176@nixpkgs.nixlore.dev>
In-Reply-To: <405004.rc2078235203@nixpkgs.nixlore.dev>
References: <405004@nixpkgs.nixlore.dev> <405004.rc2078235203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405004#discussion_r2078236176
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/code-cursor/package.nix b/pkgs/by-name/co/code-cursor/package.nix
> @@ -162,7 +163,8 @@ stdenvNoCC.mkDerivation {
>  
>        wrapProgram $out/bin/cursor \
>          --add-flags "--update=false" \
> -        --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=x11 --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}} --no-update"
> +        --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=x11 --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}} --no-update" \
> +        --add-flags ${lib.escapeShellArg commandLineArgs}

okay, you suck.
