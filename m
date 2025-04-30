From: "gvolpe" <gvolpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zoom-us: allow to select xdg-desktop-portal packages
Date: Wed, 30 Apr 2025 16:51:41 +0000
Message-ID: <403064.rc2069099092@nixpkgs.nixlore.dev>
In-Reply-To: <403064.patch.3d01f3bfe8ec@nixpkgs.nixlore.dev>
References: <403064@nixpkgs.nixlore.dev> <403064.patch.3d01f3bfe8ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403064#discussion_r2069099092
X-GitHub-Login: gvolpe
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

What do you think about having `xdg-desktop-portal` support disabled by default? I think most folks don't need it, e.g.

```
xdgDesktopPortalPkgs ? []
```

Then at use site you'd do this instead of adding a list of default packages:

```diff
-   ++ lib.optional (xdgDesktopPortalPkgs pkgs != [ ]) pkgs.xdg-desktop-portal
-   ++ xdgDesktopPortalPkgs pkgs;
+   ++ xdgDesktopPortalPkgs;
```

You mentioned the following [here](https://github.com/NixOS/nixpkgs/pull/397036#discussion_r2068757509):

> It's not that easy as buildFHSEnv wants a function that picks the right packages out of its sole pkgs argument. 

But I don't think this is necessarily the case. What I propose works just as fine, the override can be a simple list.

---

With this derivation in place, users that want `xdg-desktop-portal` support can easily override it, e.g.:

### Hyprland support

```nix
final: prev:

{
  zoom-us = prev.zoom-us.override {
    xdgDesktopPortalPkgs = [
      prev.xdg-desktop-portal;
      prev.xdg-desktop-portal-hyprland;
    ];
  };
}
```
