From: "vertiKarl" <vertiKarl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: OBS-Studio + decklink + blackmagic-desktop-video does not display Intensity Pro 4k.
Date: Sun, 21 Jul 2024 14:25:55 +0000
Message-ID: <328925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/328925
X-GitHub-Login: vertiKarl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When trying to use OBS-Studio with my Intensity Pro 4k it does not recognize the decklink/blackmagic-desktop-video drivers.
So I can't use my capture card at all in OBS.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Put the following inside configuration.nix:
```
hardware.decklink.enable = true;
services.udev.packages = with pkgs; [
	blackmagic-desktop-video
  ];
environment.systemPackages = {
    ...
    obs-studio
    blackmagic-desktop-video
    linuxKernel.packages.linux_zen.decklink # or switch with your preferred kernel
}
```
and add blackmagic as a kernel module inside hardware-configuration.nix.
2. rebuild
3. Start obs with `obs | grep decklink` and immediately see the missing libDeckLinkAPI.so

### Expected behavior
Obs just picks up the capture card.

### Screenshots
Just running obs
![Just running obs](https://i.imgur.com/PnOYChB.png)
Running obs with LD_LIBRARY_PATH set
![Running obs with LD_LIBRARY_PATH set](https://i.imgur.com/hfW8Ogb.png)

### Additional context
I tried:
- obs package alongside the blackmagic ones
- wrapOBS with other plugins
- Also when launching obs with LD_LIBRARY_PATH set to the blackmagic-desktop-video library, it finds the capture card but it doesn't display any input from it

I am still new to NixOS and am probably just missing a simple config somewhere, so any help would be appreciated!
I am btw not yet using flakes or home-manager, if that matters.

I recently switched from ArchLinux where it's basically just a pull from this [AUR package](https://aur.archlinux.org/packages/decklink) and enabling the systemd service
`# systemctl enable --now DesktopVideoHelper.service`

I hope this is the right place to ask/report. I also attached my configuration.nix and hardware-configuration file (though github wants them as .txt),
[configuration.txt](https://github.com/user-attachments/files/16324785/configuration.txt)
[hardware-configuration.txt](https://github.com/user-attachments/files/16324792/hardware-configuration.txt)
Also a log of obs without the LD_LIBRARY_PATH environment variable set:
[obs.log](https://github.com/user-attachments/files/16324812/obs.log)
and with it set:
[obs-with-ld-set.log](https://github.com/user-attachments/files/16324813/obs-with-ld-set.log)


If any crucial information is missing please let me know!


### Notify maintainers

@Naxdy 

### Metadata

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.8-zen1, NixOS, 24.11 (Vicuna), 24.11pre655136.1d9c2c9b3e71`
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
GitHub: https://github.com/NixOS/nixpkgs/issues/328925
