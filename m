From: "gvolpe" <gvolpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] zoom-us: use `buildFHSEnv`, update, `xdg-desktop-portal`, minor improvements
Date: Wed, 30 Apr 2025 08:09:09 +0000
Message-ID: <397036.rc2068124261@nixpkgs.nixlore.dev>
In-Reply-To: <397036.rc2067562669@nixpkgs.nixlore.dev>
References: <397036@nixpkgs.nixlore.dev> <397036.rc2067562669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397036#discussion_r2068124261
X-GitHub-Login: gvolpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zo/zoom-us/package.nix b/pkgs/by-name/zo/zoom-us/package.nix
> @@ -2,245 +2,165 @@
> [...]
> +      pkgs.lxqt.xdg-desktop-portal-lxqt
> +      pkgs.plasma5Packages.xdg-desktop-portal-kde
> +      pkgs.xdg-desktop-portal
> +      pkgs.xdg-desktop-portal-gnome
> +      pkgs.xdg-desktop-portal-gtk
> +      pkgs.xdg-desktop-portal-hyprland
> +      pkgs.xdg-desktop-portal-wlr
> +      pkgs.xdg-desktop-portal-xapp

@philiptaron that's a good point. I wanted to raise this issue and forgot about it 🤦🏽‍♂️ 

I was thinking this could be make configurable so that's easy to override, e.g. instead of

```
xdgDesktopPortalSupport ? true,
```

We could have:

```
xdgDesktopPortals ? [],
```

So then in my case, I can have the following overlay:

```nix
final: prev:

{
  zoom-us = prev.zoom-us.override { 
    xdgDesktopPortals = [ pkgs.xdg-desktop-portal-hyprland ];
  };
}
```

Perhaps the default can be the full list as it currently is for those users that don't care about the closure size and just want an out-of-the-box derivation that works ™️ 

Thoughts @Yarny0 ?
