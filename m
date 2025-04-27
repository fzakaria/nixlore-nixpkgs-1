From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] code-cursor: 0.48.9 -> 0.49.6
Date: Sun, 27 Apr 2025 23:06:40 +0000
Message-ID: <401864.rc2062743631@nixpkgs.nixlore.dev>
In-Reply-To: <401864.rc2062729290@nixpkgs.nixlore.dev>
References: <401864@nixpkgs.nixlore.dev> <401864.rc2062729290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401864#discussion_r2062743631
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/code-cursor/package.nix b/pkgs/by-name/co/code-cursor/package.nix
> @@ -162,7 +161,8 @@ stdenvNoCC.mkDerivation {
>        substituteInPlace $out/share/applications/cursor.desktop --replace-fail "/usr/share/cursor/cursor" "$out/bin/cursor"
>  
>        wrapProgram $out/bin/cursor \
> -        --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}} --no-update"
> +        --add-flags "--update=false" \
> +        --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=x11 --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}} --no-update"

Good question! `--update=false` tells cursor not to run its automatic updates. `--no-update` disables the automatic update module in electron and is added by most derivations.
