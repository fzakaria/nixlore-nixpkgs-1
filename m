From: "ionutnechita" <ionutnechita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yandex-browser: 24.7.1.1120-1 -> 24.12.1.712-1
Date: Sun, 10 Nov 2024 17:47:39 +0000
Message-ID: <351447.rc1835749123@nixpkgs.nixlore.dev>
In-Reply-To: <351447.rc1828964309@nixpkgs.nixlore.dev>
References: <351447@nixpkgs.nixlore.dev> <351447.rc1828964309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351447#discussion_r1835749123
X-GitHub-Login: ionutnechita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/yandex-browser/default.nix b/pkgs/applications/networking/browsers/yandex-browser/default.nix
> @@ -147,29 +167,49 @@ in stdenv.mkDerivation rec {
> [...]
> +                 --add-flags "--disable-gpu-compositing" \
> +                 --add-flags "--in-process-gpu" \
> +                 --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}}" \
> +                 --set-default FONTCONFIG_FILE "${fontconfig.out}/etc/fonts/fonts.conf" \
> +                 --set-default FONTCONFIG_PATH "${fontconfig.out}/etc/fonts" \
> +                 --set-default LIBGL_DRIVERS_PATH "${mesa.drivers}/lib:${mesa.drivers}/lib/dri" \
> +                 --set-default LIBVA_DRIVERS_PATH "${mesa.drivers}/lib:${mesa.drivers}/lib/dri" \
> +                 --prefix XDG_DATA_DIRS : ${gtk3}/share/gsettings-schemas/${gtk3.name} \

how could i do this?
