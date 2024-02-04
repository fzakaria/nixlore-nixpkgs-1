From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Error on setting keymap as "in" for India
Date: Sun, 04 Feb 2024 12:49:46 +0000
Message-ID: <286281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/286281
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When I set a keymap for India as `in` for my configuration, like:
```nix
{ pkgs, ... }:
{
  # Set your time zone.
  time.timeZone = "Europe/Rome";

  # Select internationalisation properties.
  i18n.defaultLocale = "en_US.UTF-8";

  console = {
    earlySetup = true;
    font = "${pkgs.terminus_font}/share/consolefonts/ter-v24n.psf.gz";
    packages = with pkgs; [ terminus_font ];
    keyMap = "in";
  };

  # Configure keymap in X11
  services.xserver = {
    exportConfiguration = true;
    layout = "us";
    xkbVariant = "";
  };
}
```
I get the following error:
```
building Nix...
building the system configuration...
these 10 derivations will be built:
  /nix/store/7clip383mdigmpzs2kj92rrbii7awlsm-keymap.drv
  /nix/store/7k1kq10ksndyff0c76h2llk3xdrh2fyv-stage-1-init.sh.drv
  /nix/store/08wln0dmjr0kca5hkwjwhc8sa6cl0467-initrd-linux-6.1.76.drv
  /nix/store/3bfmi6hg65fnsqkkvwmfz8ml40h6lwqs-boot.json.drv
  /nix/store/3fw3a3li2211cz8f8004q0swbyn5rd78-vconsole.conf.drv
  /nix/store/cf2w242hsyhqnq0avfw2sdskzxlzbzal-X-Restart-Triggers-reload-systemd-vconsole-setup.drv
  /nix/store/mvwlhg0hm3y6a3c03krq96xa19az5kx8-unit-reload-systemd-vconsole-setup.service.drv
  /nix/store/w06f9121p97744v2z226kfydjvm3s8zz-system-units.drv
  /nix/store/vjwr8pq0c2br7zizrdkk32icy9ymj0ig-etc.drv
  /nix/store/m9hkwz503fqgjvl6sf0zmcjambx6xrgv-nixos-system-athenaos-23.11.3920.25e3d4c0d359.drv
this path will be fetched (0.00 MiB download, 0.02 MiB unpacked):
  /nix/store/lb44g5xx8fwfqprfbgjjk23l1ikjl3hy-kbd-2.6.3-dev
building '/nix/store/3fw3a3li2211cz8f8004q0swbyn5rd78-vconsole.conf.drv'...
copying path '/nix/store/lb44g5xx8fwfqprfbgjjk23l1ikjl3hy-kbd-2.6.3-dev' from 'https://cache.nixos.org'...
building '/nix/store/7clip383mdigmpzs2kj92rrbii7awlsm-keymap.drv'...
building '/nix/store/cf2w242hsyhqnq0avfw2sdskzxlzbzal-X-Restart-Triggers-reload-systemd-vconsole-setup.drv'...
loadkeys: Unable to open file: in: No such file or directory
error: builder for '/nix/store/7clip383mdigmpzs2kj92rrbii7awlsm-keymap.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/7k1kq10ksndyff0c76h2llk3xdrh2fyv-stage-1-init.sh.drv' failed to build
error: 1 dependencies of derivation '/nix/store/08wln0dmjr0kca5hkwjwhc8sa6cl0467-initrd-linux-6.1.76.drv' failed to build
error: 1 dependencies of derivation '/nix/store/m9hkwz503fqgjvl6sf0zmcjambx6xrgv-nixos-system-athenaos-23.11.3920.25e3d4c0d359.drv' failed to build
```
I retrieved the keymap code by using the command:
```sh
localectl list-x11-keymap-layouts
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Set `console.keyMap = "in";`
2. Run `sudo nixos-rebuild switch`

### Expected behavior
No error during the set of `in` keymap.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.76, NixOS, 23.11 (Tapir), 23.11.3920.25e3d4c0d359`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/286281
