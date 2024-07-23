From: "gvolpe" <gvolpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom-us support notice for wayland screensharing - no longer can screenshare.
Date: Tue, 23 Jul 2024 14:43:02 +0000
Message-ID: <322970.c2245452638@nixpkgs.nixlore.dev>
In-Reply-To: <322970@nixpkgs.nixlore.dev>
References: <322970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322970#issuecomment-2245452638
X-GitHub-Login: gvolpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Which xdk-desktop-portal backend you use?

As described in the comment, just the `xdg-desktop-portal` binary. I also tried to symlink it to `xdg-desktop-portal-hyprland`, but I got the pop-up message once again. I also tried adding both:

```nix
systemd.tmpfiles.rules = [
  "L+ /usr/libexec/xdg-desktop-portal - - - - ${pkgs.xdg-desktop-portal}/libexec/xdg-desktop-portal"
  "L+ /usr/libexec/xdg-desktop-portal-hyprland - - - - ${pkgs.xdg-desktop-portal-hyprland}/libexec/xdg-desktop-portal-hyprland"
];
```

Sill out of luck. 

> The best workaround that i think is the web app,

The web app is a no-op for me, I need to be able to look at the attendants while I present. Also, it doesn't work for me on Firefox (clicking on share screen results in nothing, but that's a problem for another day).

Downgrading the app + pipewire works fine for me now, so I don't plan to upgrade until they fix it in 5 years or so XD
