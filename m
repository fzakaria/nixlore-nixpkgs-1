From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] lact: 0.6.0 -> 0.7.4
Date: Fri, 16 May 2025 20:07:05 +0000
Message-ID: <374771.c2887586278@nixpkgs.nixlore.dev>
In-Reply-To: <374771@nixpkgs.nixlore.dev>
References: <374771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374771#issuecomment-2887586278
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tried this on my system by adding `lact` to `systemd.packages` and `environment.systemPackages`.  The lactd service now successfully loads the GPU information, and nvidia management library,
```log
May 17 07:55:52 aidaltower systemd[1]: Started GPU Control Daemon.
May 17 07:55:52 aidaltower lact[1602942]: 2025-05-16T19:55:52.569050Z  INFO lact_daemon::socket: listening on "/run/lactd.sock"
May 17 07:55:52 aidaltower lact[1602942]: 2025-05-16T19:55:52.569069Z  INFO lact_daemon::server: TCP listener disabled
May 17 07:55:52 aidaltower lact[1602942]: 2025-05-16T19:55:52.590839Z  INFO lact_daemon::server::handler: Nvidia management library loaded
May 17 07:55:52 aidaltower lact[1602942]: 2025-05-16T19:55:52.611605Z  INFO lact_daemon::server::handler: initialized nvidia controller for GPU 10DE:2206-1043:87B0-0000:09:00.0 at '/sys/class/drm/card1/device'
May 17 07:55:52 aidaltower lact[1602942]: 2025-05-16T19:55:52.612318Z  INFO lact_daemon::server::handler: initialized 1 GPUs
```
But the LACT GUI is horribly broken.  It looks like this, does not respond to any input, and outputs Vulkan errors from [GSK](https://en.wikipedia.org/wiki/GTK_Scene_Graph_Kit).

This is on `nixos-unstable`, running Plasma 6 Wayland on an RTX3080 with the nvidia proprietary driver version `575.51.02`.

![image](https://github.com/user-attachments/assets/af75047d-5a44-432b-be8a-0df14e023965)
```console
(lact:1605600): Gtk-WARNING **: 07:59:20.578: Unknown key gtk-modules in /home/aidan/.config/gtk-4.0/settings.ini
2025-05-16T19:59:21.022575Z  INFO lact_client::connection::unix: connecting to service at "/run/lactd.sock"

(lact:1605600): Gdk-WARNING **: 07:59:21.575: ../gdk/wayland/gdkcursor-wayland.c:210 cursor image size (32) not an integer multiple of theme size (24)

(lact:1605600): Gdk-WARNING **: 07:59:21.583: ../gdk/wayland/gdkcursor-wayland.c:210 cursor image size (64) not an integer multiple of theme size (24)

(lact:1605600): Gsk-WARNING **: 07:59:26.193: vkQueueSubmit(): The logical or physical device has been lost. (VK_ERROR_DEVICE_LOST) (-4)

(lact:1605600): Gdk-WARNING **: 07:59:28.572: ../gdk/wayland/gdkcursor-wayland.c:210 cursor image size (64) not an integer multiple of theme size (24)

(lact:1605600): Gdk-WARNING **: 07:59:31.118: ../gdk/wayland/gdkcursor-wayland.c:210 cursor image size (64) not an integer multiple of theme size (24)

(lact:1605600): Gdk-WARNING **: 07:59:31.119: ../gdk/wayland/gdkcursor-wayland.c:210 cursor image size (64) not an integer multiple of theme size (24)

(lact:1605600): Gdk-WARNING **: 07:59:31.119: ../gdk/wayland/gdkcursor-wayland.c:210 cursor image size (64) not an integer multiple of theme size (24)

(lact:1605600): Gdk-WARNING **: 07:59:33.061: ../gdk/wayland/gdkcursor-wayland.c:210 cursor image size (64) not an integer multiple of theme size (24)

(lact:1605600): Gdk-WARNING **: 07:59:35.385: ../gdk/wayland/gdkcursor-wayland.c:210 cursor image size (64) not an integer multiple of theme size (24)

(lact:1605600): Gdk-WARNING **: 07:59:35.488: ../gdk/wayland/gdkcursor-wayland.c:210 cursor image size (64) not an integer multiple of theme size (24)

(lact:1605600): Gsk-WARNING **: 07:59:36.418: vkQueueSubmit(): The logical or physical device has been lost. (VK_ERROR_DEVICE_LOST) (-4)

(lact:1605600): Gdk-WARNING **: 07:59:37.628: ../gdk/wayland/gdkcursor-wayland.c:210 cursor image size (64) not an integer multiple of theme size (24)

(lact:1605600): Gdk-WARNING **: 07:59:37.628: ../gdk/wayland/gdkcursor-wayland.c:210 cursor image size (64) not an integer multiple of theme size (24)

(lact:1605600): Gdk-WARNING **: 07:59:37.628: ../gdk/wayland/gdkcursor-wayland.c:210 cursor image size (64) not an integer multiple of theme size (24)

(lact:1605600): Gdk-WARNING **: 07:59:37.762: ../gdk/wayland/gdkcursor-wayland.c:210 cursor image size (64) not an integer multiple of theme size (24)
```
