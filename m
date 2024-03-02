From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mediathekview: Add desktop file and add JVM options
Date: Sat, 02 Mar 2024 09:10:08 +0000
Message-ID: <278357.rc1509926037@nixpkgs.nixlore.dev>
In-Reply-To: <278357.rc1508296381@nixpkgs.nixlore.dev>
References: <278357@nixpkgs.nixlore.dev> <278357.rc1508296381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278357#discussion_r1509926037
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mediathekview/default.nix b/pkgs/applications/video/mediathekview/default.nix
> @@ -37,6 +38,18 @@ stdenv.mkDerivation rec {
> [...]
>  
> +  desktopItems = makeDesktopItem {
> +    name = "MediathekView";
> +    exec = meta.mainProgram;
> +    icon = "MediathekView";
> +    desktopName = meta.mainProgram;
> +    genericName = "MediathekView";
> +    comment = meta.description;

Good call. I just set those attributes directly now, without referring to `meta`.
