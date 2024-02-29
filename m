From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mediathekview: Add desktop file and add JVM options
Date: Thu, 29 Feb 2024 23:10:38 +0000
Message-ID: <278357.rc1508296381@nixpkgs.nixlore.dev>
In-Reply-To: <278357.patch.4ed99a51a77d@nixpkgs.nixlore.dev>
References: <278357@nixpkgs.nixlore.dev> <278357.patch.4ed99a51a77d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278357#discussion_r1508296381
X-GitHub-Login: SuperSandro2000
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

A change to meta should ideally not trigger a rebuild
