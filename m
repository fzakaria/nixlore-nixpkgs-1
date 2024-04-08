From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/gnome: make wrapGAppsHook4 more discoverable
Date: Mon, 08 Apr 2024 15:48:40 +0000
Message-ID: <302599.rc1556068847@nixpkgs.nixlore.dev>
In-Reply-To: <302599.patch.9f90c73360f9@nixpkgs.nixlore.dev>
References: <302599@nixpkgs.nixlore.dev> <302599.patch.9f90c73360f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302599#discussion_r1556068847
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/gnome.section.md b/doc/languages-frameworks/gnome.section.md
> @@ -62,6 +62,18 @@ In the rare case you need to use icons from dependencies (e.g. when an app force
>  
>  To avoid costly file system access when locating icons, GTK, [as well as Qt](https://woboq.com/blog/qicon-reads-gtk-icon-cache-in-qt57.html), can rely on `icon-theme.cache` files from the themes' top-level directories. These files are generated using `gtk-update-icon-cache`, which is expected to be run whenever an icon is added or removed to an icon theme (typically an application icon into `hicolor` theme) and some programs do indeed run this after icon installation. However, since packages are installed into their own prefix by Nix, this would lead to conflicts. For that reason, `gtk3` provides a [setup hook](#ssec-gnome-hooks-gtk-drop-icon-theme-cache) that will clean the file from installation. Since most applications only ship their own icon that will be loaded on start-up, it should not affect them too much. On the other hand, icon themes are much larger and more widely used so we need to cache them. Because we recommend installing icon themes globally, we will generate the cache files from all packages in a profile using a NixOS module. You can enable the cache generation using `gtk.iconCache.enable` option if your desktop environment does not already do that.
>  
> +It's also worth noting that some GTK4 packages rely on `gtk-update-icon-cache` to generate icon theme cache in Meson build scripts. They can be replaced with `gtk4-update-icon-cache` in GTK4 package, without adding GTK3 to `nativeBuildInputs`. This is usually something like:

I am not fond of documenting downstream hacks for stuff that should be fixed upstream. Opened a tracking issue https://github.com/NixOS/nixpkgs/issues/302605
