From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gnome-clocks: add missing gstreamer dependency
Date: Sat, 06 Jul 2024 08:20:48 +0000
Message-ID: <324495.rc1667328609@nixpkgs.nixlore.dev>
In-Reply-To: <324495.patch.1f9ac8af5891@nixpkgs.nixlore.dev>
References: <324495@nixpkgs.nixlore.dev> <324495.patch.1f9ac8af5891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324495#discussion_r1667328609
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/apps/gnome-clocks/default.nix b/pkgs/desktops/gnome/apps/gnome-clocks/default.nix
> @@ -54,14 +55,9 @@ stdenv.mkDerivation rec {
> [...]
> -  preFixup = ''
> -    gappsWrapperArgs+=(
> -      # Fallback sound theme
> -      --prefix XDG_DATA_DIRS : "${sound-theme-freedesktop}/share"
> -    )
> -  '';
> +  ] ++ (with gst_all_1; [ # GStreamer plugins needed for Alarms
> +    gstreamer gst-plugins-base gst-plugins-good

Could you please make it one package per line?
