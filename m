From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vala-panel-appmenu: init at 25.04
Date: Thu, 01 May 2025 19:50:36 +0000
Message-ID: <374302.rc2070721246@nixpkgs.nixlore.dev>
In-Reply-To: <374302.rc2070508852@nixpkgs.nixlore.dev>
References: <374302@nixpkgs.nixlore.dev> <374302.rc2070508852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374302#discussion_r2070721246
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vala-panel-appmenu/package.nix b/pkgs/by-name/va/vala-panel-appmenu/package.nix
> @@ -0,0 +1,136 @@
> [...]
> +# single combination to be build by hydra
> +{
> +  lib,
> +  budgie-desktop,
> +  fetchFromGitLab,
> +  glib,
> +  gobject-introspection,
> +  gtk2,

This works for me:
```ShellSession
$ git clone https://github.com/rilian-la-te/vala-panel-appmenu
$ cd vala-panel-appmenu/subprojects/appmenu-gtk-module
$ nix-shell -p glib pkg-config vala gobject-introspection meson ninja libwnck
$ meson setup build -Dgtk=3
$ cd build; ninja
$ ldd lib/libappmenu-gtk3-parser.so | grep gtk
        libgtk-3.so.0 => /nix/store/3a9adsqp2manm80f0haaz45p35jmdmw5-gtk+3-3.24.49/lib/libgtk-3.so.0 (0x00007f1aac400000)
        libgdk-3.so.0 => /nix/store/3a9adsqp2manm80f0haaz45p35jmdmw5-gtk+3-3.24.49/lib/libgdk-3.so.0 (0x00007f1aaccef000)
```

So `mesonFlags = [ "-Dappmenu-gtk-module:gtk=3" ];` should work.
