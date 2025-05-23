From: "alienzj" <alienzj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lan-mouse: install desktop and icon file
Date: Fri, 23 May 2025 03:00:48 +0000
Message-ID: <409262.rc2103703493@nixpkgs.nixlore.dev>
In-Reply-To: <409262.rc2103684450@nixpkgs.nixlore.dev>
References: <409262@nixpkgs.nixlore.dev> <409262.rc2103684450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409262#discussion_r2103703493
X-GitHub-Login: alienzj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lan-mouse/package.nix b/pkgs/by-name/la/lan-mouse/package.nix
> @@ -45,11 +46,20 @@ rustPlatform.buildRustPackage rec {
> [...]
> +  postInstall = ''
> +    wrapProgram $out/bin/lan-mouse \
> +      --set GDK_PIXBUF_MODULE_FILE "$GDK_PIXBUF_MODULE_FILE"
> +
> +    install -Dm444 de.feschber.LanMouse.desktop -t $out/share/applications
> +    install -Dm444 lan-mouse-gtk/resources/de.feschber.LanMouse.svg -t $out/share/icons/hicolor/scalable/apps
> +  '';
> +

https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/gnome.section.md#gdkpixbuf-loaders-ssec-gnome-gdk-pixbuf-loaders
