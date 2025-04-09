From: "SolidEva" <SolidEva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom-us can't find xdg-desktop-portal
Date: Wed, 09 Apr 2025 01:52:18 +0000
Message-ID: <359533.c2788076555@nixpkgs.nixlore.dev>
In-Reply-To: <359533@nixpkgs.nixlore.dev>
References: <359533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359533#issuecomment-2788076555
X-GitHub-Login: SolidEva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tried the following on sway
```
systemd.tmpfiles.rules = [
  "L+ /usr/share/xdg-desktop-portal/portals - - - - /run/current-system/sw/share/xdg-desktop-portal/portals "
  "L+ /usr/libexec/xdg-desktop-portal-gtk - - - - ${pkgs.xdg-desktop-portal-gtk}/libexec/xdg-desktop-portal-gtk "
  "L+ /usr/libexec/xdg-desktop-portal-wlr - - - - ${pkgs.xdg-desktop-portal-wlr}/libexec/xdg-desktop-portal-wlr "
  "L+ /usr/libexec/xdg-desktop-portal - - - - ${pkgs.xdg-desktop-portal}/libexec/xdg-desktop-portal "
];
```
and that worked once i set the `Zoom Settings-> Screen Sharing -> Advanced -> Screen Capture Mode On Wayland` to `Pipewire Mode`
though one problem is that i can only share entire an screen, even if i only select a single window

going to try the FHS build next...


EDIT: 
seems the sharing individual window problem is likely due to sway: https://github.com/emersion/xdg-desktop-portal-wlr/issues/107#issuecomment-1596107337

also i tried the zoom FHS build from the PR by @Yarny0 and it worked out of the box without any other modifications!
