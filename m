From: "steinuil" <steinuil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Chromium apps wrapped with buildFHSEnvBubblewrap don't work on X11 when XAUTHORITY is stored in /run
Date: Fri, 05 Apr 2024 11:24:17 +0000
Message-ID: <301813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301813
X-GitHub-Login: steinuil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I tried to run the Heroic Games Launcher (which is an Electron application and is wrapped using `buildFHSEnvBubblewrap` in NixOS), but it returns an error:
```
Authorization required, but no authorization protocol specified

[74969:0405/130128.036942:ERROR:ozone_platform_x11.cc(240)] Missing X server or $DISPLAY
[74969:0405/130128.036952:ERROR:env.cc(255)] The platform failed to initialize.  Exiting
```
Which I suspect is related to Xauth, because the `$DISPLAY` env var is definitely set in my terminal.

I think this is what causes it:

I enabled `user-authority-in-system-dir` in LightDM to try and clean up my `$HOME` directory. This option makes LightDM start the X11 server with the `.Xauthority` file in `/run/lightdm/<username>/xauthority` rather than `$HOME/.Xauthority`, which is also reflected in the `XAUTHORITY` env variable.

I suspect that the bubblewrap env does not expose `/run/lightdm`, so Electron doesn't find the `.Xauthority` file and doesn't even try to connect to the X11 display. I kind of confirmed this by copying `/run/lightdm/<username>/xauthority` to `~/.Xauthority` and started heroic with `XAUTHORITY=~/.Xauthority heroic`, which worked.

I see that there's already a fix for SDDM which places XAUTHORITY in `/tmp`. Would it be possible to also fix the situation where XAUTHORITY is in `/run`?

https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/build-fhsenv-bubblewrap/default.nix#L209

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable `user-authority-in-system-dir` in lightdm config:
    ```nix
    {
      services.xserver.displayManager.lightdm.extraConfig = ''
        [LightDM]
        user-authority-in-system-dir=true
      '';
    }
    ```
2. Start an X11 session through LightDM
3. Run `heroic`

### Expected behavior

Heroic Games Launcher connects to the X11 server using the Xauthority file in `/run/lightdm/<username>/xauthority`.

### Notify maintainers

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.22, NixOS, 24.05 (Uakari), 24.05.20240321.20f77aa`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `not found`

```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/301813
