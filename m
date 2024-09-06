From: "mobergmann" <mobergmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Electron apps don't launch: Cannot find target for triple amdgcn
Date: Fri, 06 Sep 2024 21:05:03 +0000
Message-ID: <340196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340196
X-GitHub-Login: mobergmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When launching (unstable) anytype (from terminal or gnome) the GUI is not appearing/ no window is spawned. I updated my system and the next day it stopped working. It seems as some (probably the usual) background processes are started. When running the anytype AppImage, from their website, with appimage-run, the problem does *not* occure. I have an AMD GPU, if that is  important. I also removed the `~/.config/anytype/` directory to reduce the likely hood of an configuration error.

### Steps To Reproduce
I am not sure, but the steps to reproduce the behavior on my system are:
1. get unstable anytype
2. launch anytype

### Expected behavior
A GUI/Window appearing.

### Screenshots
```
~ anytype
[ConfigManager].init: { channel: 'latest', theme: 'system' }
[Server] start /nix/store/7p228scg0h2bs6d8b1w6m6287w099krl-anytype-0.42.5-extracted/resources/app.asar.unpacked/dist/anytypeHelper /home/mobergmann/.config/anytype
mw grpc: build on 2024-08-28 17:25:05 +0000 UTC at #3647351f8c8586b053944c998243cc2e15122d22

gRPC server started at: 127.0.0.1:34861
gRPC Web proxy started at: 127.0.0.1:38831

ac: Unknown GPU, using 0 for raster_config
Cannot find target for triple amdgcn-- Unable to find target for this triple (no targets are registered)
[UpdateManager].init, channel:  latest
[InstallNativeMessaging] Manifest skipped: Chrome
[InstallNativeMessaging] Manifest skipped: Chromium
[InstallNativeMessaging] Manifest written: /home/mobergmann/.config/BraveSoftware/Brave-Browser/NativeMessagingHosts/com.anytype.desktop.json
[InstallNativeMessaging] Manifest skipped: BraveFlatpak
[63352:0906/224845.775714:ERROR:browser_main_loop.cc(278)] Gtk: gtk_widget_add_accelerator: assertion 'GTK_IS_ACCEL_GROUP (accel_group)' failed
[63352:0906/224845.993075:ERROR:gpu_process_host.cc(1002)] GPU process exited unexpectedly: exit_code=139
ac: Unknown GPU, using 0 for raster_config
Cannot find target for triple amdgcn-- Unable to find target for this triple (no targets are registered)
[63352:0906/224846.335839:ERROR:gpu_process_host.cc(1002)] GPU process exited unexpectedly: exit_code=139
ac: Unknown GPU, using 0 for raster_config
Cannot find target for triple amdgcn-- Unable to find target for this triple (no targets are registered)
[63352:0906/224846.677835:ERROR:gpu_process_host.cc(1002)] GPU process exited unexpectedly: exit_code=139
```
### Additional context
None

### Notify maintainers

@running-grass

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.48, NixOS, 24.05 (Uakari), 24.05.4639.6f6c45b5134a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"home-manager-24.05.tar.gz, home-manager-unstable, nixos-24.05, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/340196
