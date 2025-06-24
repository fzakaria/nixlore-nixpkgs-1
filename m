From: "christoph-heiss" <christoph-heiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foxglove-studio: init at 2.37.0
Date: Tue, 24 Jun 2025 14:02:33 +0000
Message-ID: <417985.rc2164107879@nixpkgs.nixlore.dev>
In-Reply-To: <417985.patch.6f6eb93373d1@nixpkgs.nixlore.dev>
References: <417985@nixpkgs.nixlore.dev> <417985.patch.6f6eb93373d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417985#discussion_r2164107879
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/foxglove-studio/package.nix b/pkgs/by-name/fo/foxglove-studio/package.nix
> @@ -0,0 +1,131 @@
> [...]
> +    libxcb
> +    libxkbcommon
> +    mesa
> +    nspr
> +    nss
> +    pango
> +    udev
> +    x11basic

This list should be based on the upstream `debian/control` file:
```
Depends: libgtk-3-0, libnotify4, libnss3, libxtst6, xdg-utils, libatspi2.0-0, libdrm2, libgbm1, libxcb-dri3-0
Recommends: libappindicator3-1
``` 

and not unnecessarily bloat closure size.

This roughly translates into:
```nix
  buildInputs = [
    alsa-lib
    at-spi2-core
    gtk3
    libXtst
    libappindicator
    libdrm
    libgbm
    libnotify
    libxcb
    nss
  ];
```
if I haven't missed anything.

Nothing in the package seems to link to `libxtst` tho - so either it dlopen()s it or upstream cannot package properly.
(The latter is not than unprobable, as the Debian package doesn't depend on ALSA but links against it ..)

As for `xdg-utils` - guess some binary of that package is called at runtime?
