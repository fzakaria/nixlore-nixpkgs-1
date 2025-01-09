From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom-us can't find xdg-desktop-portal
Date: Thu, 09 Jan 2025 21:59:02 +0000
Message-ID: <359533.c2581322128@nixpkgs.nixlore.dev>
In-Reply-To: <359533@nixpkgs.nixlore.dev>
References: <359533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359533#issuecomment-2581322128
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It works for me after properly configuring xdg-desktop-portals, specifically wlr when running sway. You can find my configuration here: https://github.com/bobvanderlinden/nixos-config/blob/12dc52d0e286c932a1f3e02bccb2bb457e5dd9c0/system/modules/suites/sway.nix#L42-L108

This is using the zoom-us version from nixos-24.11.

I think for hyprland you'd need something like:

```nix
xdg.portal = {
  extraPortals = [
    xdg-desktop-portal-hyprland
  ];
  config.hyprland = {
    "org.freedesktop.impl.portal.ScreenCast" = "hyprland";
  };
  
};
```

Confirm that screensharing is working using a less funky application (like chrome/firefox).

In addition I have the following in my `~/.config/zoomus.conf`:

```
enableWaylandShare=true
xwayland=true
```

And I have the following configured in the gui settings of Zoom -> Settings -> Screen Share -> Advanced:

![image](https://github.com/user-attachments/assets/7846eeab-128b-4e7a-a574-0d23bc8160ff)

It still looks a bit funky when actually attempting to screenshare:

![image](https://github.com/user-attachments/assets/2e76eee8-a7d7-4941-a4b0-2eb018191af0)

But at least when using System Desktop Capture, it works:

![image](https://github.com/user-attachments/assets/04891fc9-94bb-43cc-bc1a-f0483a52ce26)
