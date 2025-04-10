From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-desktop-portal-gtk: stop depending on gnome-settings-daemon at runtime
Date: Thu, 10 Apr 2025 20:28:25 +0000
Message-ID: <347739.rc2038267759@nixpkgs.nixlore.dev>
In-Reply-To: <347739.rc1795977363@nixpkgs.nixlore.dev>
References: <347739@nixpkgs.nixlore.dev> <347739.rc1795977363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347739#discussion_r2038267759
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/xdg-desktop-portal-gtk/default.nix b/pkgs/development/libraries/xdg-desktop-portal-gtk/default.nix
> @@ -36,8 +36,16 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    (runCommand "gnome-settings-daemon-${gnome-settings-daemon.version}-gsettings-schemas" {} ''
> +      mkdir -p $out/share
> +      cp -r ${gnome-settings-daemon}/share/gsettings-schemas/ $out/share/
> +    '')
> +  ];
> +
> +  mesonFlags = [
> +    # only useful on Gnome which uses xdg-desktop-portal-gnome

I do not think asking upstreams to create their own wallpaper portals so that it can be dropped from x-d-p-gtk would be likely to succeed – it would require duplication of efforts for a not very important feature because of reason that is only an issue because of Nix eschewing FHS.

Now that the portals are configurable, we could split `x-d-p-gtk` package and patch `${budgie-desktop}/share/xdg-desktop-portal/budgie-portals.conf` to use `org.freedesktop.impl.portal.Wallpaper=gtk-walpaper` but not sure it is worth the effort.
