From: "dawidd6" <dawidd6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gtk4 dark theme broken since upgrade to 23.11
Date: Sat, 01 Jun 2024 17:45:59 +0000
Message-ID: <274554.c2143528678@nixpkgs.nixlore.dev>
In-Reply-To: <274554@nixpkgs.nixlore.dev>
References: <274554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/274554#issuecomment-2143528678
X-GitHub-Login: dawidd6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Only way I got it into using dark mode was like this:
> > `GTK_THEME=Adwaita-dark <program>` but that's not feasible when using dmenu
>
> This sounds like OP is using libadwaita-based GTK 4 apps, where changing the `gtk-theme` GSettings key (from `org.gnome.desktop.interface` schema) does not work.
>
> The rest of you are are probably encountering unrelated issue triggered by #278941.
>
> In short, `Adwaita-Dark` should not be used these days since it is unmaintained. The aforementioned PR removes it from the default installation.
>
> You should instead use the `Adwaita` theme shipped with GTK 3, which has dark theme built in (if you set `gtk-application-prefer-dark-theme=1` in GTK 3 config).
>
> For GTK 4 apps not using libadwaita, the theme is called `Default`, `gtk-application-prefer-dark-theme=1` (in GTK 4 config) should work there as well.
>
> For libadwaita-based GTK 4 apps, you need to set the `color-scheme` GSettings key (from `org.gnome.desktop.interface` schema) to `'prefer-dark'`.

This should be put in 24.05 release notes. I've just run into this problem and your post really helped. Thanks!
