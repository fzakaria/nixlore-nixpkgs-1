From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] andromeda-gtk-theme: init at version 0-unstable-2024-03-04
Date: Sat, 16 Mar 2024 12:21:31 +0000
Message-ID: <294436.rc1527165255@nixpkgs.nixlore.dev>
In-Reply-To: <294436.patch.30baa5a96a54@nixpkgs.nixlore.dev>
References: <294436@nixpkgs.nixlore.dev> <294436.patch.30baa5a96a54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294436#discussion_r1527165255
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/andromeda-gtk-theme/default.nix b/pkgs/data/themes/andromeda-gtk-theme/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    gtk-engine-murrine
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/share/themes/Andromeda-gtk
> +    cp -r $src/* $out/share/themes/Andromeda-gtk
> +    runHook postInstall

```suggestion
    runHook preInstall

    mkdir -p $out/share/themes/Andromeda-gtk
    cp -r * $out/share/themes/Andromeda-gtk

    # remove uneeded files, which are not distributed in https://www.gnome-look.org/p/2039961/
    rm -r $out/share/themes/*/Art
    rm -r $out/share/themes/*/LICENSE
    rm -r $out/share/themes/*/README.md
    rm -r $out/share/themes/*/{package.json,package-lock.json,Gulpfile.js}
    rm -r $out/share/themes/*/src
    rm -r $out/share/themes/*/cinnamon/*.scss
    rm -r $out/share/themes/*/gnome-shell/{earlier-versions,extensions,*.scss}
    rm -r $out/share/themes/*/gtk-2.0/{assets.svg,assets.txt,links.fish,render-assets.sh}
    rm -r $out/share/themes/*/gtk-3.0/{apps,widgets,*.scss}
    rm -r $out/share/themes/*/gtk-4.0/{apps,widgets,*.scss}
    rm -r $out/share/themes/*/xfwm4/{assets,render_assets.fish}

    runHook postInstall
```

The github repository contains the source code for the theme, and many files are not needed when installing the theme. You can see which files are needed by looking at the theme page in the gnome-look site, which has the archive files available for download and installation.
