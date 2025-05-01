From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zoom-us: allow to select xdg-desktop-portal packages
Date: Thu, 01 May 2025 18:20:02 +0000
Message-ID: <403064.rc2070618498@nixpkgs.nixlore.dev>
In-Reply-To: <403064.rc2069099092@nixpkgs.nixlore.dev>
References: <403064@nixpkgs.nixlore.dev> <403064.rc2069099092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403064#discussion_r2070618498
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zo/zoom-us/package.nix b/pkgs/by-name/zo/zoom-us/package.nix
> @@ -3,7 +3,19 @@
>    lib,
>    fetchurl,
>    pulseaudioSupport ? true,
> -  xdgDesktopPortalSupport ? true,
> +  xdgDesktopPortalPkgs ? (

> What do you think about having `xdg-desktop-portal` support disabled by default?

I don't know.  I would tend to keep the default values so that an ingenouos user gets as much functionality as possible.  A complaint that `zoom-us` uses too much disk space appears much less serious to me than a complaint that `zoom-us` does not allow screen sharing.  But my opinion in that case is very weak.  I'm not using `xdg-desktop-portal` myself, and I can't estimate how many users do.

> But I don't think this is necessarily the case. What I propose works just as fine, the override can be a simple list.

Well, it's probably not necessary, but I don't think the current interface is really bad either.  I try to avoid deviating from the `buildFHSEnv` API any more than needed, to reduce the probability of any future breakage (and I learnd that "it works" doesn't necessarily mean that everything works).

> With this derivation in place, users that want `xdg-desktop-portal` support can easily override it, e.g.:

With my current implementation, that's also quite simple:

```nix
final: prev:

{
  zoom-us = prev.zoom-us.override {
    xdgDesktopPortalPkgs = pkgs: [ pkgs.xdg-desktop-portal-hyprland; ];
  };
}
```

(Please tell me if I'm wrong; then that would be a bug in my implementation.)

If you really want to add a list, you can just do that:

```nix
final: prev:

{
  zoom-us = prev.zoom-us.override {
    xdgDesktopPortalPkgs = lib.const [ pkgs.xdg-desktop-portal-hyprland; ];
  };
}
```

That said, I just pushed two more commits that add a NixOS module (and a test).  That module adds the packages from `xdg.portal.extraPortals` without respecting the function's `pkgs` argument (like in the second example above).  I don't see an (easy) way of using that `pkgs` argument and the list in `xdg.portal.extraPortals` at the same time.  However, I try to at least keep the package itself as pure as possible.
