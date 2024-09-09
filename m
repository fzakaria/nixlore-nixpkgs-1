From: "meteokr" <meteokr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Documentation: VirtualGL has no working examples
Date: Mon, 09 Sep 2024 00:35:22 +0000
Message-ID: <340636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340636
X-GitHub-Login: meteokr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

I cannot find any examples of how to get VirtualGL to run with TurboVNC. The steps to reproduce my issue is that I have these relevent settings added in my configuration.nix.
```

    environment.systemPackages = with pkgs; [
      turbovnc
      virtualgl
    ];

    hardware.opengl.enable = true;
    hardware.opengl.driSupport32Bit = true;

    services.xserver.enable = true;

    services.xserver.displayManager.lightdm.enable = true;
    services.xserver.desktopManager.xfce.enable = true;

    networking.firewall.allowedTCPPorts = [ 5901 ];
```
This is the command used to start the server.
`vncserver -fg -geometry 800x600 -vgl -securitytypes none`
Results in output:
```
Desktop 'TurboVNC: hostname:1 (username)' started on display username:1

Starting applications specified in /nix/store/ag2k6m8dr633i0dhxl02810j3pqizzqx-turbovnc-3.1/bin/xstartup.turbovnc
(Enabling VirtualGL)
Log file is /home/username/.vnc/username:1.log
```
From another machine I connect to the VNC instance, and within the xterm window I run vglrun glxinfo.
```
vglrun glxinfo
name of display: :1
Authorization required, but no authorization protocol specified

[VGL] ERROR: Could not open display :0.
```
Here https://github.com/NixOS/nixpkgs/pull/195608 it seems to be that others are able to test VirtuaGL no problem, but what commands are they using to test this or how are their test configured? I can't seem to find any literature describing how to use this either from https://search.nixos.org/options?channel=24.05&from=0&size=50&sort=relevance&type=packages&query=virtualgl or https://nixos.wiki/index.php?search=virtualgl&go=Go

Upstream documentation doesn't support NixOS, and I unfortunately can't find anyone else attempting to use this with an actual GPU and not just using software rendering. I'm using a server with an AMD GPU so there's no Nvidia driver issues that should be affecting this.

## Proposal

Document an example of how to use VirtualGL with some VNC server service with hardware acceleration.

## Checklist

- [X] checked [latest Nixpkgs manual] \([source][nixpkgs-source]) and [latest NixOS manual] \([source][nixos-source])
- [X] checked [open documentation issues] for possible duplicates
- [X] checked [open documentation pull requests] for possible solutions

[latest Nixpkgs manual]: https://nixos.org/manual/nixpkgs/unstable/
[latest NixOS manual]: https://nixos.org/manual/nixos/unstable/
[nixpkgs-source]: https://github.com/NixOS/nixpkgs/tree/master/doc
[nixos-source]: https://github.com/NixOS/nixpkgs/tree/master/nixos/doc/manual
[open documentation issues]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+label%3A%229.needs%3A+documentation%22
[open documentation pull requests]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+documentation%22%2C%226.topic%3A+documentation%22

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/340636
