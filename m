From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heroic: fix icon sizes
Date: Wed, 16 Oct 2024 04:31:27 +0000
Message-ID: <348918.rc1802334850@nixpkgs.nixlore.dev>
In-Reply-To: <348918.patch.b321d3d5843a@nixpkgs.nixlore.dev>
References: <348918@nixpkgs.nixlore.dev> <348918.patch.b321d3d5843a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348918#discussion_r1802334850
X-GitHub-Login: aidalgol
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

Probably don't even need to quote `$size`, but should use brace expansion to prevent the `x` from being treated as part of the bare `$` expansion.
```suggestion
      dir="$out/share/icons/hicolor/${size}x${size}/apps"
```
