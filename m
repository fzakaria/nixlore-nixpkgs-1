From: "sudoforge" <sudoforge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: trezor-suite fails to see device
Date: Fri, 19 Jan 2024 06:16:17 +0000
Message-ID: <281975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281975
X-GitHub-Login: sudoforge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`trezor-suite` launches, but fails to see a connected hardware wallet.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install `trezor-suite` (nonfree license)
2. Run `trezor-suite` from a terminal.
3. Plug in a trezor hardware wallet, unlock it, and see that the application does not react to the device being plugged in.

### Expected behavior

I'd expect the application to react to the device being plugged in, and show its dashboard.

### Screenshots

N/A - it just sits on the default "connect your device" screen.

### Additional context

I'm on Wayland.

I've tried different cables and ports. I've installed `trezor-udev-rules`. Nothing changes. The only logs the application emits are below, none of which seem like an obvious culprit to me (unless it's related to the `portal.FileChooser` + xdg-settings errors):

```
$ trezor-suite >&1

# ya'll should probably prioritize security-related warnings
(node:7508) [DEP0005] DeprecationWarning: Buffer() is deprecated due to security and usability issues. Please use the Buffer.alloc(), Buffer.allocUnsafe(), or Buffer.from() methods instead.
(Use `trezor-suite --trace-deprecation ...` to show where the warning was created)

# perhaps this is related?
[7508:0118/224649.138220:ERROR:object_proxy.cc(577)] Failed to call method: org.freedesktop.DBus.Properties.Get: object_path= /org/freedesktop/portal/desktop: org.freedesktop.DBus.Error.InvalidArgs: No such interface “org.freedesktop.portal.FileChooser”
[7508:0118/224649.138260:ERROR:select_file_dialog_linux_portal.cc(280)] Failed to read portal version property
xdg-settings: invalid application name
Try 'xdg-settings --help' for more information.
xdg-settings: invalid application name
Try 'xdg-settings --help' for more information.
xdg-settings: invalid application name
Try 'xdg-settings --help' for more information.
xdg-settings: invalid application name
Try 'xdg-settings --help' for more information.
xdg-settings: invalid application name
Try 'xdg-settings --help' for more information.
xdg-settings: invalid application name
Try 'xdg-settings --help' for more information.
xdg-settings: invalid application name
Try 'xdg-settings --help' for more information.
xdg-settings: invalid application name
Try 'xdg-settings --help' for more information.
xdg-settings: invalid application name
Try 'xdg-settings --help' for more information.
xdg-settings: invalid application name
Try 'xdg-settings --help' for more information.
xdg-settings: invalid application name
Try 'xdg-settings --help' for more information.

# an initial request on first startup to the tor interface, which hasn't started yet
request-manager: connect ECONNREFUSED 127.0.0.1:35067

# no idea what's going on here
[7550:0118/224651.320307:ERROR:gl_surface_presentation_helper.cc(260)] GetVSyncParametersIfAvailable() failed for 1 times!
[7550:0118/224707.231981:ERROR:gl_surface_presentation_helper.cc(260)] GetVSyncParametersIfAvailable() failed for 2 times!
[7550:0118/224711.234930:ERROR:gl_surface_presentation_helper.cc(260)] GetVSyncParametersIfAvailable() failed for 3 times!
```

### Notify maintainers

@prusnak 

### Metadata

```console
[user@system:~]$ nix run nixpkgs#nix-info -- -m      
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.8, NixOS, 24.05 (Uakari), 24.05.20240102.bd645e8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `""`
 - nixpkgs: `/etc/channels/nixpkgs`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/281975
