From: "jotapesse" <jotapesse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: insync first start GUI can't open web browser to setup account, no icon on panel
Date: Fri, 01 Dec 2023 18:13:05 +0000
Message-ID: <264124.c1836564728@nixpkgs.nixlore.dev>
In-Reply-To: <264124@nixpkgs.nixlore.dev>
References: <264124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264124#issuecomment-1836564728
X-GitHub-Login: jotapesse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! Any update on this? I'm now on NixOS stable 23.11 "Tapir" but issue persists.

OS: NixOS 23.11 (stable) "Tapir"
KDE Plasma Version: 5.27.9
KDE Frameworks Version: 5.112.0
Qt Version: 5.15.11
Windows system: Wayland
Default Web browser: Google Chrome

```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.3, NixOS, 23.11 (Tapir), 23.11.928.50aa30a13c4a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

After some research I believe this is not specific to the insync package, I get the exact same behaviour on caprine in example. Seems to be related to the XDG Portals integration? Is insync an Appimage wraper as well? Related discussion: [Annoyances - Executing browser from URL links within](https://discourse.nixos.org/t/annoyances-executing-browser-from-url-links-within/29305)). I did try to enable the XDG Portals integration as detailed for the slack package [here](https://nixos.wiki/wiki/Slack) but to no avail. Issue persists. Any hint on how this can be resolved?

```
xdg = {
  portal = {
    enable = true;
    extraPortals = with pkgs; [
      xdg-desktop-portal-wlr
      xdg-desktop-portal-gtk
    ];
    gtkUsePortal = true;
  };
};
```
