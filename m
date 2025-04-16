From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [release-24.11] heroic: take NIXOS_OZONE_WL into account
Date: Wed, 16 Apr 2025 21:03:31 +0000
Message-ID: <399138.rc2047760239@nixpkgs.nixlore.dev>
In-Reply-To: <399138.patch.eee86cc546f9@nixpkgs.nixlore.dev>
References: <399138@nixpkgs.nixlore.dev> <399138.patch.eee86cc546f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399138#discussion_r2047760239
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/heroic/default.nix b/pkgs/games/heroic/default.nix
> @@ -86,11 +86,10 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -      --replace-fail "Exec=heroic-run" "Exec=heroic"
> -    mkdir -p "$out/share/applications" "$out/share/icons/hicolor/scalable/apps"
> -    ln -s "$out/share/heroic/flatpak/com.heroicgameslauncher.hgl.desktop" "$out/share/applications"
> -    ln -s "$out/share/heroic/src/frontend/assets/heroic-icon.svg" "$out/share/icons/hicolor/scalable/apps/com.heroicgameslauncher.hgl.svg"
> +    install -D "flatpak/com.heroicgameslauncher.hgl.desktop" "$out/share/applications/com.heroicgameslauncher.hgl.desktop"
> +    install -D "src/frontend/assets/heroic-icon.svg" "$out/share/icons/hicolor/scalable/apps/com.heroicgameslauncher.hgl.svg"
> +    substituteInPlace "$out/share/applications/com.heroicgameslauncher.hgl.desktop" \
> +      --replace-fail "Exec=heroic-run --ozone-platform-hint=auto" "Exec=heroic"

I think this is changing more than a backport of this fix should be.  Could you please change this to only modify the search-and-replace operation?
