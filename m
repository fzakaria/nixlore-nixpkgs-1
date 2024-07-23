From: "SrTobi" <SrTobi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Enabling Geoclue2 should enable services.avahi
Date: Tue, 23 Jul 2024 22:06:36 +0000
Message-ID: <329522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329522
X-GitHub-Login: SrTobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I noticed that redshift doesn't find the location via geoclue2 anymore. It seems that geoclue2 requires another service called `avahi`, which didn't run on my system.

Setting
```
location.provider = "geoclue2";
```
enables the geoclue2 service, but that one fails to provide location data. Asking for the status gives
```shell
[~]$ systemctl status geoclue

Jul 23 23:35:30 thinkjet systemd[1]: Starting Location Lookup Service...
Jul 23 23:35:30 thinkjet .geoclue-wrappe[86012]: Failed to open /etc/geoclue/conf.d/: Error opening directory “/etc/geoclue/conf.d/”: No such file or directory
Jul 23 23:35:30 thinkjet .geoclue-wrappe[86012]: Failed to connect to avahi service: Daemon not running
Jul 23 23:35:30 thinkjet systemd[1]: Started Location Lookup Service.
```
after manually enabling `avahi` via
```
services.avahi.enable = true;
```
Everything works fine...

__Note:__ I think for many people the avahi service is automatically enabled by other settings. For example guix, gnome, and pulseaudio with hasZeroconf will enable avahi.

### Expected behavior

I think when the geoclue2 service is enabled, the avahi service should be enabled too.

### Notify maintainers

@davidak, @bobby285271

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.41, NixOS, 24.11 (Vicuna), 24.11pre655874.68c9ed8bbed9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/329522
