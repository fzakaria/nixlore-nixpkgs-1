From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] z-library-desktop: init at 3.1.0
Date: Mon, 25 Aug 2025 15:33:47 +0000
Message-ID: <399610.rc2298441483@nixpkgs.nixlore.dev>
In-Reply-To: <399610.patch.0576bbbc9ddd@nixpkgs.nixlore.dev>
References: <399610@nixpkgs.nixlore.dev> <399610.patch.0576bbbc9ddd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399610#discussion_r2298441483
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/z-/z-library-desktop/package.nix b/pkgs/by-name/z-/z-library-desktop/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +    asar e app.asar app
> +    rm app.asar
> +    rm -r app/dist/tor # seems useless
> +    ln -s dist app/public
> +    popd
> +
> +    makeWrapper "${lib.getExe electron}" $out/bin/z-library \
> +      --add-flags $phome/resources/app

When wrapping `electron` I usually add these two lines:
```
--set-default ELECTRON_FORCE_IS_PACKAGED 1 \
--add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}"
```
The first one is to ensure that the app runs in the release mode instead of debug -- not sure if it makes a difference here but it does for some apps. The second one automatically enables native wayland mode, see [the wiki page](https://wiki.nixos.org/w/index.php?title=Wayland&mobileaction=toggle_view_mobile#Electron_and_Chromium).
