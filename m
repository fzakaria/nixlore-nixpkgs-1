From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lan-mouse: install desktop and icon file
Date: Fri, 23 May 2025 08:54:53 +0000
Message-ID: <409262.rc2104144365@nixpkgs.nixlore.dev>
In-Reply-To: <409262.patch.e340fef5de52@nixpkgs.nixlore.dev>
References: <409262@nixpkgs.nixlore.dev> <409262.patch.e340fef5de52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409262#discussion_r2104144365
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lan-mouse/package.nix b/pkgs/by-name/la/lan-mouse/package.nix
> @@ -45,11 +46,22 @@ rustPlatform.buildRustPackage rec {
> [...]
> +  postInstall = ''
> +    install -Dm444 de.feschber.LanMouse.desktop -t $out/share/applications
> +    install -Dm444 lan-mouse-gtk/resources/de.feschber.LanMouse.svg -t $out/share/icons/hicolor/scalable/apps
> +  '';
> +
> +  # enable support for SVG icons in GTK
> +  preFixup = ''
> +    gappsWrapperArgs+=(--set GDK_PIXBUF_MODULE_FILE "$GDK_PIXBUF_MODULE_FILE")

Seems not needed when we have `wrapGAppsHook4`. It's now like this:

```
# ------------------------------------------------------------------------------------
# The C-code for this binary wrapper has been generated using the following command:


makeCWrapper '/nix/store/q04hb1kpkxa1vpkzk78hsx87d4v53p2l-lan-mouse-0.10.0/bin/.lan-mouse-wrapped' \
    --inherit-argv0 \
    --prefix 'GIO_EXTRA_MODULES' ':' '/nix/store/0rq9g4rvssd2ldp9x854h49fn0gb2l43-dconf-0.40.0-lib/lib/gio/modules' \
    --set 'GDK_PIXBUF_MODULE_FILE' '/nix/store/14spdmgq38vmzywkkm65s65ab6923y6p-librsvg-2.60.0/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache' \
    --prefix 'XDG_DATA_DIRS' ':' '/nix/store/qs0qccw02m0jmf8m1i6f274v3cyni56z-gsettings-desktop-schemas-48.0/share/gsettings-schemas/gsettings-desktop-schemas-48.0:/nix/store/c32l5amwpibpjsiymkzysfgxq4r9xi41-gtk4-4.18.5/share/gsettings-schemas/gtk4-4.18.5' \
    --prefix 'XDG_DATA_DIRS' ':' '/nix/store/q04hb1kpkxa1vpkzk78hsx87d4v53p2l-lan-mouse-0.10.0/share' \
    --set 'GDK_PIXBUF_MODULE_FILE' '/nix/store/14spdmgq38vmzywkkm65s65ab6923y6p-librsvg-2.60.0/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache'


# (Use `nix-shell -p makeBinaryWrapper` to get access to makeCWrapper in your shell)
# ------------------------------------------------------------------------------------
```
