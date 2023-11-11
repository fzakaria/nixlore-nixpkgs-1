From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Documentation/feature: How to configure GNOME Remote Desktop
Date: Sat, 11 Nov 2023 03:45:51 +0000
Message-ID: <266774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266774
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Update 2025-09-26



## Problem

[`services.gnome.gnome-remote-desktop.enable = true`](https://search.nixos.org/options?channel=23.05&show=services.gnome.gnome-remote-desktop.enable&from=0&size=50&sort=relevance&type=packages&query=gnome-remote-desktop) seems to only [enable PipeWire](https://github.com/NixOS/nixpkgs/blob/nixos-23.05/nixos/modules/services/desktops/gnome/gnome-remote-desktop.nix#L28) and [install a package](https://github.com/NixOS/nixpkgs/blob/nixos-23.05/nixos/modules/services/desktops/gnome/gnome-remote-desktop.nix#L30). As far as I can tell:

- It doesn't enable any service, or explain how to enable/create a service to run a GNOME Remote Desktop server.
- It doesn't explain which port needs to be opened to connect to such an RDP server remotely.
- The package and port number aren't configurable, unlike many other services.
- The [relevant wiki page](https://nixos.wiki/wiki/Remote_Desktop) doesn't mention this setting or service at all.
- (There are questions on Reddit and Discourse about this, with vague answers and unclear resolutions.)

## Proposal

- Enable a service with a name like "gnome-remote-desktop" when `services.gnome.gnome-remote-desktop.enable = true`. [Currently](https://github.com/NixOS/nixpkgs/blob/2741b4b489b55df32afac57bc4bfd220e8bf617e/nixos/modules/services/desktops/gnome/gnome-remote-desktop.nix), this misleadingly does not create a service.
- Add a setting to open the firewall for GNOME Remote Desktop, for example `services.gnome.gnome-remote-desktop.openFirewall`, default `false`.  Add documentation to `services.gnome.gnome-remote-desktop.enable` referencing this new setting.
- If possible, add a setting for which IP ranges the service should listen to.
- Add a `services.gnome.gnome-remote-desktop.port` setting to configure the port. Include (or link to) documentation for opening this port to achieve an actually usable service. This way it would be possible to *explicitly* link any firewall rules to this port.
- Add a `services.gnome.gnome-remote-desktop.package` setting to configure which package should be used for the service.
- Update the wiki page to at least mention the relevant setting(s) for GNOME Remote Desktop.

## Checklist

- [x] checked [latest Nixpkgs manual] \([source][nixpkgs-source]) and [latest NixOS manual] \([source][nixos-source])
- [x] checked [open documentation issues] for possible duplicates
- [x] checked [open documentation pull requests] for possible solutions

[latest Nixpkgs manual]: https://nixos.org/manual/nixpkgs/unstable/
[latest NixOS manual]: https://nixos.org/manual/nixos/unstable/
[nixpkgs-source]: https://github.com/NixOS/nixpkgs/tree/master/doc
[nixos-source]: https://github.com/NixOS/nixpkgs/tree/master/nixos/doc/manual
[open documentation issues]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+label%3A%229.needs%3A+documentation%22
[open documentation pull requests]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+documentation%22%2C%226.topic%3A+documentation%22

@NixOS/gnome

---
GitHub: https://github.com/NixOS/nixpkgs/issues/266774
