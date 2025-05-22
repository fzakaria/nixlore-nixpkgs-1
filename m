From: "sylfn" <sylfn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnome-shell: Screencasts are recorded in VP8, not in H.264 because of missing GStreamer plugins
Date: Thu, 22 May 2025 12:51:14 +0000
Message-ID: <409755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409755
X-GitHub-Login: sylfn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

GNOME Shell can record screencasts in [different formats](https://gitlab.gnome.org/GNOME/gnome-shell/-/blob/gnome-47/js/dbusServices/screencast/screencastService.js?ref_type=heads#L32), but will [fall back](https://gitlab.gnome.org/GNOME/gnome-shell/-/blob/gnome-47/js/dbusServices/screencast/screencastService.js?ref_type=heads#L527) to software VP8 if neither [va](https://gstreamer.freedesktop.org/documentation/va/) nor [openh264](https://gstreamer.freedesktop.org/documentation/openh264/) GStreamer plugins are working correctly. These plugins are included only in `gst_all_1.gst-plugins-bad` which `gnome-shell` [does not depend upon](https://github.com/NixOS/nixpkgs/blob/72841a4a8761d1aed92ef6169a636872c986c76d/pkgs/by-name/gn/gnome-shell/package.nix#L164-L168).

### Steps to reproduce

1. Run GNOME Shell in nested mode
   ```shell
   nix-shell -p gnome-shell --run 'dbus-run-session gnome-shell --nested'
   ```
3. Press `Print Screen` key
4. Record the entire screen for about two seconds
5. Go to `~/Videos/Screencasts` and check the latest file's extension

### Expected behaviour

The screencasts are recorded in .mp4 format with H.264 codec

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

Adding `gst_all_1.gst-plugins-bad` to `nix-shell` makes GNOME Shell record screencasts in H.264, though I don't know if it uses `va` or `openh264` GStreamer plugin.

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.2, NixOS, 24.11 (Vicuna), 24.11.716947.26d499fc9f1d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.1
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/yuki/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/yuki/.nix-profile/etc/xdg/nix/nix.conf:/home/yuki/.local/state/nix/profile/etc/xdg/nix/nix.conf:/home/yuki/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/yuki/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/store/jcp2mz9zq0ra6dsm9a9y3mcm0cm5rzy5-gnome-settings-daemon-47.2/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/n66yfzxmhvw809rpbi5fxb7d8ib8rr1s-lix-2.91.1/share`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

### Notify maintainers

@NixOS/GNOME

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
GitHub: https://github.com/NixOS/nixpkgs/issues/409755
