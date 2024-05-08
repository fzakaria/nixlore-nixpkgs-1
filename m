From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ledger-live-desktop: support NIXOS_OZONE_WL
Date: Wed, 08 May 2024 03:23:58 +0000
Message-ID: <309800.rc1593335739@nixpkgs.nixlore.dev>
In-Reply-To: <309800.patch.fa19de9a8f39@nixpkgs.nixlore.dev>
References: <309800@nixpkgs.nixlore.dev> <309800.patch.fa19de9a8f39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309800#discussion_r1593335739
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/ledger-live-desktop/default.nix b/pkgs/applications/blockchains/ledger-live-desktop/default.nix
> @@ -22,6 +22,10 @@ appimageTools.wrapType2 rec {
>      ${imagemagick}/bin/convert ${appimageContents}/ledger-live-desktop.png -resize 512x512 ledger-live-desktop_512.png
>      install -m 444 -D ledger-live-desktop_512.png $out/share/icons/hicolor/512x512/apps/ledger-live-desktop.png
>  
> +    source "${makeWrapper}/nix-support/setup-hook"
> +    wrapProgram "$out/bin/${pname}" \
> +       --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform=wayland --enable-features=WaylandWindowDecorations}}"

```suggestion
       --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform=wayland --enable-features=WaylandWindowDecorations --enable-wayland-ime}}"
```
