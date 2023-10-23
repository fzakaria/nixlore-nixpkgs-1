From: "IncredibleLaser" <IncredibleLaser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kwin: syslog flooding with "Dropping a screencast frame because the compositor is slow"
Date: Mon, 23 Oct 2023 16:44:50 +0000
Message-ID: <262976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262976
X-GitHub-Login: IncredibleLaser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When running kwin under wayland with screensharing, the syslog gets spammed with the message "kwin_screencast: Dropping a screencast frame because the compositor is slow". See https://bugs.kde.org/show_bug.cgi?id=467574; upstream bug says 20 to 30 times a second, I' ve had certain seconds where the same entry is repeated about 2000 times (see attached [log extract](https://github.com/NixOS/nixpkgs/files/13073426/screencast.log)). 

This from my point of view is both a nuisance and a security issue because it just drowns your log in bogus messages under the right or wrong circumstances and also blows up the log, which can lead to too early rotation and vacuuming.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Start Plasma (Wayland) from your login screen.
2. Share a window, e.g. using OBS or a video call solution, or whatever, it can happen in more situations though less spammy.
3. syslog gets spammed

### Expected behavior
Syslog should not get spammed with the messages

### Mitigation
A patch exists at https://github.com/FireBurn/PortageStuff/blob/53f540ce02d32c1e8e9f13f23e0fcd3b9205e96b/patches/kde-plasma/kwin/spam.patch that completely disables the log entry for this particular issue as a workaround until the bug is properly fixed upstream. If you have enabled plasma via `services.xserver.desktopManager.plasma5.enable`, add the following to your overlays (adjust for patch location, maybe even via prev.fetchPatch):

    libsForQt5 = prev.libsForQt5.overrideScope' (lfqt5final: lfqt5prev: {
      plasma5 = lfqt5prev.plasma5.overrideScope' (p5final: p5prev: {
        kwin = p5prev.kwin.overrideAttrs (old: {
          patches = (old.patches or []) ++ [
            ./patches/spam.patch
          ];
        });
      });
    });


### Notify maintainers
@ttuegel @nyanloutre 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
laser@powerbox ~> nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.58, NixOS, 23.11 (Tapir), 23.11.20231019.7c9cc5a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.1`
 - channels(root): `"nixos, nur"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/262976
