From: "sss123next" <sss123next@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xdg-desktop-portal-gtk: does not set DISPLAY= properly on X11, fails to start
Date: Mon, 07 Apr 2025 15:21:59 +0000
Message-ID: <396840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/396840
X-GitHub-Login: sss123next
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

xdg-desktop-portal does not work on X11 (awesomewm).
`systemctl restart --user xdg-desktop-portal.service` failing with:
```
Apr 07 17:51:59 sss-desktop systemd[3195]: Starting Portal service...
Apr 07 17:52:49 sss-desktop .xdg-desktop-po[409726]: Failed to create settings proxy: Ошибка вызова StartServiceByName для org.freedesktop.impl.portal.desktop.gtk: Истекло время ожидания
Apr 07 17:52:49 sss-desktop .xdg-desktop-po[409726]: No skeleton to export
Apr 07 17:53:14 sss-desktop .xdg-desktop-po[409726]: Failed to create file chooser proxy: Ошибка вызова StartServiceByName для org.freedesktop.impl.portal.desktop.gtk: Истекло время ожидания
Apr 07 17:53:14 sss-desktop .xdg-desktop-po[409726]: No skeleton to export
Apr 07 17:53:29 sss-desktop systemd[3195]: xdg-desktop-portal.service: start operation timed out. Terminating.
Apr 07 17:53:29 sss-desktop systemd[3195]: xdg-desktop-portal.service: Failed with result 'timeout'.
Apr 07 17:53:29 sss-desktop systemd[3195]: Failed to start Portal service.
```

but actual reason is failed `xdg-desktop-portal-gtk.service`, which is failing with:
```
Apr 07 17:53:42 sss-desktop systemd[3195]: Starting Portal service (GTK/GNOME implementation)...
Apr 07 17:53:42 sss-desktop .xdg-desktop-po[410285]: cannot open display: 
Apr 07 17:53:42 sss-desktop systemd[3195]: xdg-desktop-portal-gtk.service: Main process exited, code=exited, status=1/FAILURE
Apr 07 17:53:42 sss-desktop systemd[3195]: xdg-desktop-portal-gtk.service: Failed with result 'exit-code'.
Apr 07 17:53:42 sss-desktop systemd[3195]: Failed to start Portal service (GTK/GNOME implementation).
```

so as quick and dirty workaround i just added DISPLAY into `xdg-desktop-portal-gtk.service` unit statically like this: `Environment=DISPLAY=:0 ` which is incorrect, but i confirmed what it resolves issue.

### Steps to reproduce

configuration.nix:
```
...
services.xserver = {  windowManager.awesome.enable = true;                                                                                                                                                                                                                      
      displayManager.startx.enable = true;
};
...
 xdg = {
terminal-exec.enable = true;
 portal = {                                                                                                                                                                                                                                                
        enable = true;
        wlr.enable = true;
 extraPortals = with pkgs; [
          xdg-desktop-portal-gtk
          xdg-desktop-portal-hyprland ];
};
};
...
```

1. start `awesome` via `startx`
```
cat ~/.xinitrc

#!/bin/sh


userresources=$HOME/.Xresources
usermodmap=$HOME/.Xmodmap
if [ -f $sysresources ]; then
    xrdb -merge $sysresources
fi

if [ -f $sysmodmap ]; then
    xmodmap $sysmodmap
fi

if [ -f "$userresources" ]; then
    xrdb -merge "$userresources"
fi

if [ -f "$usermodmap" ]; then
    xmodmap "$usermodmap"
fi
....
exec awesome
```
2. portal does not work.
3. manually restart `xdg-desktop-portal-gtk.service` and `xdg-desktop-portal.service`
4. see errors

### Expected behaviour

portals should work, DISPLAY environment variable should be passed to portals services properly

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

maybe related to #279434 (not duplicate)

### System metadata

```
nix-shell -p nix-info --run "nix-info -m" 
 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.9, NixOS, 25.05 (Warbler), 25.05.20250405.06f3516`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.13`
 - channels(root): `""`
 - channels(sss): `""`
 - nixpkgs: `/nix/store/w49r7p5mqixi3najc7yzw3zb1k651b30-source`
```

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/396840
