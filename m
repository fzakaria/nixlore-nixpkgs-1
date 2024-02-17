From: "naminx" <naminx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chrome-remote-desktop: init at 120.0.6099.24
Date: Sat, 17 Feb 2024 16:50:43 +0000
Message-ID: <283285.c1950254407@nixpkgs.nixlore.dev>
In-Reply-To: <283285@nixpkgs.nixlore.dev>
References: <283285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283285#issuecomment-1950254407
X-GitHub-Login: naminx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like to share my result. My machine can boot Windows or NixOS. Both OS share the same static IP (I don't know whether this is relevant) and "hostname" (Important, when each OS was given its own hostname, the following copying method did not work). I copied "host.json" and "host_unprivileged.json" from "C:\ProgramData\Google\Chrome Remote Desktop" in Windows, to "host#xxx.json" and "host#xxx.settings.json" in NixOS respectively. CRD on NixOS now stops complaining about "host#xxx.json".

For those who doesn't have Windows. I didn't try this but I would like to suggest running Ubuntu in VM/Docker on NixOS, with the same "hostname" as NixOS. Setup CRD on the VM, then copy its "host#xxx.json" to NixOS.

However, CRD complains that it cannot open display ":1", both on Wayland & X11.

Result on Plasma Wayland:

$ journalctl -b -u chrome-remote-desktop@namin
Feb 17 23:10:50 tokyo systemd[1]: Started Chrome Remote Desktop instance for namin.
Feb 17 23:10:50 tokyo (-desktop)[17693]: pam_unix(chrome-remote-desktop:session): session opened for user namin(uid=1000) by (uid=0)
Feb 17 23:10:50 tokyo chrome-remote-desktop[17693]: 2024-02-17 23:10:50,793:INFO:Using host_id: xxx
Feb 17 23:10:50 tokyo chrome-remote-desktop[17693]: 2024-02-17 23:10:50,793:WARNING:Failed to get xserver-xorg-video-dummy version: [Errno 2] No such file or directory: 'dpkg-query'
... start of loop ...
Feb 17 23:10:50 tokyo chrome-remote-desktop[17693]: 2024-02-17 23:10:50,795:INFO:Launching pipewire
Feb 17 23:10:50 tokyo chrome-remote-desktop[17693]: 2024-02-17 23:10:50,811:INFO:Launching X server and X session.
Feb 17 23:10:50 tokyo chrome-remote-desktop[17693]: 2024-02-17 23:10:50,811:INFO:Setting up and launching session
Feb 17 23:10:50 tokyo chrome-remote-desktop[17693]: 2024-02-17 23:10:50,811:INFO:Launching host process
Feb 17 23:10:50 tokyo chrome-remote-desktop[17693]: 2024-02-17 23:10:50,811:INFO:['/nix/store/30ca3w21gyhcmjlqp7dl6xlhndr5nfaw-chrome-remote-desktop/opt/google/chrome-remote-desktop/chrome-remote-desktop-host', '--host-con>
Feb 17 23:10:50 tokyo pipewire[17969]: mod.protocol-native: server 0x563926e6b820: name crd_audio#1eM0NjT2sY/pipewire is not an absolute path and no runtime dir found. Set one of PIPEWIRE_RUNTIME_DIR, XDG_RUNTIME_DIR or US>
Feb 17 23:10:50 tokyo pipewire[17969]: pw.conf: 0x563926e56000: could not load mandatory module "libpipewire-module-protocol-native": No such file or directory
Feb 17 23:10:50 tokyo pipewire[17969]: default: failed to create context: No such file or directory
Feb 17 23:10:50 tokyo chrome-remote-desktop[17693]: 2024-02-17 23:10:50,813:INFO:wait() returned (17969,65024)
Feb 17 23:10:50 tokyo chrome-remote-desktop[17693]: 2024-02-17 23:10:50,813:INFO:PipeWire process terminated
Feb 17 23:10:50 tokyo chrome-remote-desktop[17693]: 2024-02-17 23:10:50,813:INFO:Failure count for 'PipeWire' is now 1
Feb 17 23:10:50 tokyo chrome-remote-desktop[17693]: 2024-02-17 23:10:50,813:INFO:Sending SIGTERM to pipewire-pulse proc (pid=17970)
Feb 17 23:10:50 tokyo pipewire[17970]: spa.dbus: Failed to connect to session bus: Unable to autolaunch a dbus-daemon without a $DISPLAY for X11
Feb 17 23:10:50 tokyo pipewire[17970]: mod.fallback-sink: can't connect: Host is down
Feb 17 23:10:50 tokyo pipewire[17970]: default: can't run command load-module module-always-sink: Host is down
Feb 17 23:10:50 tokyo pipewire[17970]: default: acquire_rt thread:0x7f1c465aa6c0 prio:-1 not implemented
Feb 17 23:10:50 tokyo wireplumber[17971]: acquire_rt thread:0x7f177783e6c0 prio:-1 not implemented
Feb 17 23:10:50 tokyo chrome-remote-desktop[17693]: 2024-02-17 23:10:50,815:INFO:Sending SIGTERM to wireplumber proc (pid=17971)
Feb 17 23:10:50 tokyo chrome-remote-desktop[17971]: Failed to connect to PipeWire
Feb 17 23:10:50 tokyo chrome-remote-desktop[17693]: 2024-02-17 23:10:50,818:INFO:Waiting before relaunching
Feb 17 23:10:50 tokyo chrome-remote-desktop[17972]: [0217/231050.844729:INFO:remoting_me2me_host.cc(1998)] Starting host process: version 120.0.6099.24
Feb 17 23:10:50 tokyo chrome-remote-desktop[17972]: [0217/231050.845208:ERROR:xlib_support.cc(45)] Check failed: xlib_xcb_loader->Load("libX11-xcb.so.1").
Feb 17 23:10:50 tokyo chrome-remote-desktop[17972]: Authorization required, but no authorization protocol specified
Feb 17 23:10:50 tokyo chrome-remote-d[17972]: cannot open display: :1
Feb 17 23:10:51 tokyo chrome-remote-desktop[17693]: 2024-02-17 23:10:51,819:INFO:wait() returned (17972,256)
Feb 17 23:10:51 tokyo chrome-remote-desktop[17693]: 2024-02-17 23:10:51,819:INFO:Host process terminated
Feb 17 23:10:51 tokyo chrome-remote-desktop[17693]: 2024-02-17 23:10:51,819:INFO:Host exited with status 1.
Feb 17 23:10:51 tokyo chrome-remote-desktop[17976]: Authorization required, but no authorization protocol specified
Feb 17 23:10:51 tokyo chrome-remote-desktop[17976]: /nix/store/nin6wlvknkgb49h0cajdp7jc1gd15i7g-xdpyinfo-1.3.4/bin/xdpyinfo:  unable to open display ":1".
Feb 17 23:10:51 tokyo chrome-remote-desktop[17693]: 2024-02-17 23:10:51,830:INFO:Failure count for 'Display server' is now 1
Feb 17 23:10:51 tokyo chrome-remote-desktop[17693]: 2024-02-17 23:10:51,830:INFO:Failure count for 'session' is now 0
Feb 17 23:10:51 tokyo chrome-remote-desktop[17693]: 2024-02-17 23:10:51,830:INFO:Failure count for 'host' is now 0
Feb 17 23:10:51 tokyo chrome-remote-desktop[17693]: 2024-02-17 23:10:51,830:INFO:Waiting before relaunching
... go back start of loop ...

Result on Plasma X11.

$ /nix/store/...hash...-chrome-remote-desktop/opt/google/chrome-remote-desktop/chrome-remote-desktop --start --new-session
2024-02-17 23:37:32,851:INFO:Using host_id: xxx
2024-02-17 23:37:32,851:WARNING:Failed to get xserver-xorg-video-dummy version: [Errno 2] No such file or directory: 'dpkg-query'
2024-02-17 23:37:32,853:INFO:Launching pipewire
2024-02-17 23:37:32,869:INFO:Launching X server and X session.
2024-02-17 23:37:32,869:INFO:Setting up and launching session
2024-02-17 23:37:32,869:INFO:Launching host process
... go back start of loop ...
2024-02-17 23:37:32,869:INFO:['/nix/store/gnbbnxr66qslxzfylirfckamgflffp13-chrome-remote-desktop/opt/google/chrome-remote-desktop/chrome-remote-desktop-host', '--host-config=-', '--audio-pipe-name=/run/user/1000/crd_audio#1eM0NjT2sY/fifo_output', '--ssh-auth-sockname=/tmp/chromoting.namin.ssh_auth_sock', '--signal-parent']
M 23:37:32.873179            default ../src/pipewire/thread.c:105:impl_acquire_rt: acquire_rt thread:0x7fafef7e76c0 prio:-1 not implemented
[E][01737.006994] mod.protocol-pulse | [     dbus-name.c:   53 dbus_request_name()] D-Bus name org.pulseaudio.Server already taken.
[W][01737.007376] default      | [        thread.c:  105 impl_acquire_rt()] acquire_rt thread:0x7fc9665b96c0 prio:-1 not implemented
[W][01737.008322] default      | [        thread.c:  105 impl_acquire_rt()] acquire_rt thread:0x7f4923e906c0 prio:-1 not implemented
M 23:37:32.879206         pw.context ../src/pipewire/context.c:1629:pw_context_load_spa_handle: 0x13a2800: no library for api.libcamera.enum.manager: No such file or directory
M 23:37:32.879218          wp-device ../lib/wp/device.c:619:wp_spa_device_new_from_spa_factory: SPA handle 'api.libcamera.enum.manager' could not be loaded; is it installed?
M 23:37:32.879222   script/libcamera libcamera.lua:173:chunk: PipeWire's libcamera SPA missing or broken. libcamera not supported.
M 23:37:32.879612         pw.context ../src/pipewire/context.c:1629:pw_context_load_spa_handle: 0x13a2800: no library for api.alsa.enum.udev: No such file or directory
M 23:37:32.879617          wp-device ../lib/wp/device.c:619:wp_spa_device_new_from_spa_factory: SPA handle 'api.alsa.enum.udev' could not be loaded; is it installed?
M 23:37:32.879622        script/alsa alsa.lua:349:createMonitor: PipeWire's SPA ALSA udev plugin("api.alsa.enum.udev")missing or broken. Sound Cards cannot be enumerated
M 23:37:32.879808         pw.context ../src/pipewire/context.c:1629:pw_context_load_spa_handle: 0x13a2800: no library for api.v4l2.enum.udev: No such file or directory
M 23:37:32.879811          wp-device ../lib/wp/device.c:619:wp_spa_device_new_from_spa_factory: SPA handle 'api.v4l2.enum.udev' could not be loaded; is it installed?
M 23:37:32.879816        script/v4l2 v4l2.lua:164:chunk: PipeWire's V4L SPA missing or broken. Video4Linux not supported.
[W][01737.015713] pw.context   | [       context.c: 1629 pw_context_load_spa_handle()] 0x5623ebc9a120: no library for api.alsa.seq.bridge: No such file or directory
M 23:37:32.882087    m-lua-scripting ../modules/module-lua-scripting/api/api.c:387:object_activate_done: <WpNode:0x14cc190> Object activation aborted: PipeWire proxy destroyed
[0217/233732.884991:INFO:remoting_me2me_host.cc(1998)] Starting host process: version 120.0.6099.24
[0217/233732.885053:ERROR:xlib_support.cc(45)] Check failed: xlib_xcb_loader->Load("libX11-xcb.so.1").

(chrome-remote-desktop-host:20486): Gtk-WARNING **: 23:37:32.885: cannot open display: :1
2024-02-17 23:37:32,886:INFO:wait() returned (20486,256)
2024-02-17 23:37:32,886:INFO:Host process terminated
2024-02-17 23:37:32,886:INFO:Host exited with status 1.
/nix/store/nin6wlvknkgb49h0cajdp7jc1gd15i7g-xdpyinfo-1.3.4/bin/xdpyinfo:  unable to open display ":1".
2024-02-17 23:37:32,888:INFO:Failure count for 'Display server' is now 1
2024-02-17 23:37:32,888:INFO:Sending SIGTERM to pipewire proc (pid=20483)
[E][01737.022238] mod.pipe-tunnel | [module-pipe-tunn:  682 core_error()] error id:0 seq:29 res:-32 (Broken pipe): connection error
M 23:37:32.888978        wireplumber ../src/main.c:364:on_disconnected: disconnected from pipewire
2024-02-17 23:37:32,890:INFO:Sending SIGTERM to pipewire-pulse proc (pid=20484)
2024-02-17 23:37:32,891:INFO:Sending SIGTERM to wireplumber proc (pid=20485)
2024-02-17 23:37:32,891:INFO:Failure count for 'PipeWire' is now 0
2024-02-17 23:37:32,891:INFO:Failure count for 'session' is now 0
2024-02-17 23:37:32,891:INFO:Failure count for 'host' is now 0
2024-02-17 23:37:32,891:INFO:Waiting before relaunching
... go back start of loop ...
