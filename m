From: "Steinhagen" <Steinhagen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heroic: fix icon sizes
Date: Wed, 16 Oct 2024 06:45:07 +0000
Message-ID: <348918.rc1802456256@nixpkgs.nixlore.dev>
In-Reply-To: <348918.rc1802334850@nixpkgs.nixlore.dev>
References: <348918@nixpkgs.nixlore.dev> <348918.rc1802334850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348918#discussion_r1802456256
X-GitHub-Login: Steinhagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/heroic/default.nix b/pkgs/games/heroic/default.nix
> @@ -88,9 +90,19 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>        --replace-fail "Exec=heroic-run" "Exec=heroic"
> -    mkdir -p "$out/share/applications" "$out/share/icons/hicolor/512x512/apps"
> +    mkdir -p "$out/share/applications" "$out/share/icons/hicolor/scalable/apps"
>      ln -s "$out/share/heroic/flatpak/com.heroicgameslauncher.hgl.desktop" "$out/share/applications"
> -    ln -s "$out/share/heroic/flatpak/com.heroicgameslauncher.hgl.png" "$out/share/icons/hicolor/512x512/apps"
> +    install -Dm644 $out/share/heroic/src/frontend/assets/heroic-icon.svg $out/share/icons/hicolor/scalable/apps/com.heroicgameslauncher.hgl.svg
> +    for size in 16 22 32 48 64 128 256 512; do
> +      dir=$out/share/icons/hicolor/"$size"x"$size"/apps

This won't work:

       error: undefined variable 'size'
       at /nix/store/i0a3v81pvvmm63sg0rv5an3w53yhz9is-source/pkgs/games/heroic/default.nix:97:39:
           96|     for size in 16 22 32 48 64 128 256 512; do
           97|       dir="$out/share/icons/hicolor/${size}x${size}/apps"
