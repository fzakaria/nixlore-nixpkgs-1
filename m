From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-desktop-portal-gtk: stop depending on gnome-settings-daemon at runtime
Date: Thu, 10 Apr 2025 18:49:33 +0000
Message-ID: <347739.rc2038085651@nixpkgs.nixlore.dev>
In-Reply-To: <347739.rc1795977363@nixpkgs.nixlore.dev>
References: <347739@nixpkgs.nixlore.dev> <347739.rc1795977363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347739#discussion_r2038085651
X-GitHub-Login: SuperSandro2000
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

> So removing gnome-desktop breaks at least wallpaper portal in Budgie.

I am not so familiar with portals but what options do we have here? it looks like none to me 😅 unless we want to change the upstream default.
