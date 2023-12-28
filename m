From: "arthsmn" <arthsmn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Printer problem with hplipWithPlugin (HP Laserjet 1020)
Date: Thu, 28 Dec 2023 17:50:56 +0000
Message-ID: <277377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277377
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When I set up my printer, it works just fine. But, when I try to unplug and plug again or shutdown both the printer or the system the printer seems to be configured but it shows as paused and it doesn't print anything. I have to disconnect, rebuilt without the drivers part, reconnect, rebuild with the drivers part and then use the setup command again.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Configure the printer
2. Unplug or turn off both the computer or the printer
3. Plug again or turn on both the computer or the printer

### Expected behavior
The printer should work just fine, as it seems to be reconfigured.

### Screenshots
Not applicable.

### Additional context
My printer is an HP Laserjet 1020, in the drivers part I'm using hplipWithPlugin and using the command from the wiki (`NIXPKGS_ALLOW_UNFREE=1 nix-shell -p hplipWithPlugin --run 'sudo -E hp-setup'`) to setup the printer. Although I'm using nixos unstable I was having the same problem when installed nixos 23.05. I'm also using KDE Plasma btw. The part of the config that sets up the printer:
```
services.printing = {
  enable = true;
  drivers = [ pkgs.hplipWithPlugin ];
};
```
Also, this printer used to work with Fedora 36, 37 and 38. I installed the custom driver and used a setup command similar to this.

### Notify maintainers
@ttuegel

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.8, NixOS, 24.05 (Uakari), 24.05.20231222.6df37dc`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `""`
 - nixpkgs: `/nix/store/55ql4j8d47xjvfa8xggjddgfwny4n9j7-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/277377
