From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gnome-clocks: add missing gstreamer dependency
Date: Thu, 04 Jul 2024 11:27:50 +0000
Message-ID: <324495.rc1665571656@nixpkgs.nixlore.dev>
In-Reply-To: <324495.rc1665308579@nixpkgs.nixlore.dev>
References: <324495@nixpkgs.nixlore.dev> <324495.rc1665308579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324495#discussion_r1665571656
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/apps/gnome-clocks/default.nix b/pkgs/desktops/gnome/apps/gnome-clocks/default.nix
> @@ -52,6 +54,7 @@ stdenv.mkDerivation rec {
>      gnome-desktop
>      geocode-glib_2
>      geoclue2
> +    gst_all_1.gstreamer

Since the ogg file is hardcoded, and ogg is a good format IIRC, we should not need most of these. `playbin` is in base: https://gstreamer.freedesktop.org/documentation/playback/playbin.html?gi-language=c#factory-details
