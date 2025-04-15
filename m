From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heroic: take NIXOS_OZONE_WL into account
Date: Tue, 15 Apr 2025 18:34:59 +0000
Message-ID: <398931.rc2045235184@nixpkgs.nixlore.dev>
In-Reply-To: <398931.patch.669e46d96d67@nixpkgs.nixlore.dev>
References: <398931@nixpkgs.nixlore.dev> <398931.patch.669e46d96d67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398931#discussion_r2045235184
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/heroic/default.nix b/pkgs/games/heroic/default.nix
> @@ -95,7 +95,7 @@ stdenv.mkDerivation (finalAttrs: {
>      install -D "flatpak/com.heroicgameslauncher.hgl.desktop" "$out/share/applications/com.heroicgameslauncher.hgl.desktop"
>      install -D "src/frontend/assets/heroic-icon.svg" "$out/share/icons/hicolor/scalable/apps/com.heroicgameslauncher.hgl.svg"
>      substituteInPlace "$out/share/applications/com.heroicgameslauncher.hgl.desktop" \
> -      --replace-fail "Exec=heroic-run" "Exec=heroic"
> +      --replace-fail "Exec=heroic-run --ozone-platform-hint=auto" "Exec=heroic"

Indeed it looks like upstream does it in its provided desktop file.

https://github.com/Heroic-Games-Launcher/HeroicGamesLauncher/blob/741f317dba487d8c80e0beb84581de01f62ce88b/flatpak/com.heroicgameslauncher.hgl.desktop#L3
