From: "matklad" <matklad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vivaldi: support gtk4
Date: Wed, 28 Feb 2024 16:43:06 +0000
Message-ID: <291033.rc1506267458@nixpkgs.nixlore.dev>
In-Reply-To: <291033.patch.e50256c99c42@nixpkgs.nixlore.dev>
References: <291033@nixpkgs.nixlore.dev> <291033.patch.e50256c99c42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291033#discussion_r1506267458
X-GitHub-Login: matklad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/vivaldi/default.nix b/pkgs/applications/networking/browsers/vivaldi/default.nix
> @@ -4,7 +4,7 @@
>  , freetype, fontconfig, libXft, libXrender, libxcb, expat
>  , libuuid
>  , libxml2
> -, glib, gtk3, pango, gdk-pixbuf, cairo, atk, at-spi2-atk, at-spi2-core
> +, glib, gtk3, gtk4, pango, gdk-pixbuf, cairo, atk, at-spi2-atk, at-spi2-core

A similar issue exists with qt: currently vivadi is built against qt5 and doesn't work with qt6: https://github.com/NixOS/nixpkgs/pull/286522#issuecomment-1969058722

I am somewhat hesitant making vivaldy unconditionally depend on all of gtk3, gtk4, qt5, and qt6.

Maybe a better approach is to make both of these parameters?

```nix
, gtk ? gtk3
, qt ? qt5
```
