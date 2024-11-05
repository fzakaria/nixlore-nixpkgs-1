From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yandex-browser: 24.7.1.1120-1 -> 24.12.1.712-1
Date: Tue, 05 Nov 2024 08:53:28 +0000
Message-ID: <351447.rc1828962325@nixpkgs.nixlore.dev>
In-Reply-To: <351447@nixpkgs.nixlore.dev>
References: <351447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351447#discussion_r1828962325
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/yandex-browser/default.nix b/pkgs/applications/networking/browsers/yandex-browser/default.nix
> @@ -147,29 +167,49 @@ in stdenv.mkDerivation rec {
> [...]
> +                 --add-flags ${lib.escapeShellArg commandLineArgs} \
> +                 --add-flags "--disable-gpu-compositing" \
> +                 --add-flags "--in-process-gpu" \
> +                 --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}}" \
> +                 --set-default FONTCONFIG_FILE "${fontconfig.out}/etc/fonts/fonts.conf" \
> +                 --set-default FONTCONFIG_PATH "${fontconfig.out}/etc/fonts" \
> +                 --set-default LIBGL_DRIVERS_PATH "${mesa.drivers}/lib:${mesa.drivers}/lib/dri" \
> +                 --set-default LIBVA_DRIVERS_PATH "${mesa.drivers}/lib:${mesa.drivers}/lib/dri" \

Shouldn't this be using `/run/opengl-driver`?

`addDriverRunpath.driverLink` exposes this path
