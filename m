From: "vxld100" <vxld100@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hardware.acpilight.enable only allows root to modify backlight brightness
Date: Fri, 01 Mar 2024 19:08:01 +0000
Message-ID: <292638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292638
X-GitHub-Login: vxld100
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
In the [documentation](https://search.nixos.org/options?channel=23.11&show=hardware.acpilight.enable&from=0&size=50&sort=relevance&type=packages&query=acpilight) of the `hardware.acpilight.enable` option it says that the option "allows brightness control via xbacklight from users in the video group". However, when I put my user in the video group, I still need to execute an xbacklight command with sudo in order for it to give me permission to execute it.

In particular I get the following error:
```
$ xbacklight -ctrl kbd_backlight -inc 50
/run/current-system/sw/bin/xbacklight: [Errno 13] Permission denied: '/sys/class/leds/kbd_backlight/brightness'

$ groups
users wheel video networkmanager
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. set `hardware.acpilight.enable = true;`
2. put user in video group through `user.user.<username>.extraGroups = [ "video" ... ];`
3. try to execute a command like `xbacklight -ctrl kbd_backlight -inc 50`

### Expected behavior
A user in the video group should be able to execute such a command without `sudo`.

### Notify maintainers
@SeTSeR

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-linux"`
 - host os: `Linux 6.6.0-asahi, NixOS, 23.11 (Tapir), 23.11.4030.9f2ee8c91ac4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"apple-silicon-support, apple-silicon-support-temp-fix, nixos-23.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/292638
