From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cosmic-screenshot: Window capture crashes immediatelly
Date: Thu, 22 May 2025 09:46:39 +0000
Message-ID: <409441.c2900586917@nixpkgs.nixlore.dev>
In-Reply-To: <409441@nixpkgs.nixlore.dev>
References: <409441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409441#issuecomment-2900586917
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your logs show me this.

```
mag 21 20:19:39 msi cosmic-session[1781]: [2025-05-21T18:19:39Z ERROR wgpu::backend::wgpu_core] Handling wgpu errors as fatal by default
mag 21 20:19:39 msi cosmic-session[1781]: 
mag 21 20:19:39 msi cosmic-session[1781]: thread 'main' panicked at /build/xdg-desktop-portal-cosmic-1.0.0-alpha.7-vendor/wgpu-22.1.0/src/backend/wgpu_core.rs:3411:5:
mag 21 20:19:39 msi cosmic-session[1781]: wgpu error: Validation Error
mag 21 20:19:39 msi cosmic-session[1781]: 
mag 21 20:19:39 msi cosmic-session[1781]: Caused by:
mag 21 20:19:39 msi cosmic-session[1781]:   In Device::create_buffer, label = 'image upload buffer'
mag 21 20:19:39 msi cosmic-session[1781]:     Not enough memory left.
mag 21 20:19:39 msi cosmic-session[1781]: 
mag 21 20:19:39 msi cosmic-session[1781]: 
mag 21 20:19:39 msi cosmic-session[1781]: note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
```
`wgpu` crate (which is used by `xdg-desktop-portal-cosmic`) is causing this crash. The error is a `Validation Error` and seems to be caused by limited memory as evident from the `Not enough memory left.` error message.

```
mag 21 20:19:39 msi .xdg-desktop-po[1989]: A backend call failed: Message recipient disconnected from message bus without replying
```
The XDG desktop portal crashed.

```
mag 21 20:19:40 msi cosmic-session[1781]: process ' WAYLAND_DISPLAY=wayland-1 DISPLAY=:1 XDG_SESSION_TYPE=wayland WAYLAND_SOCKET=67 PORTAL_WAYLAND_SOCKET=83 /nix/store/sybwmbl6dcqwjfppq6br5h98c6nyg3m9-xdg-desktop-portal-cosmic-1.0.0-alpha.7/libexec/xdg-desktop-portal-cosmic ' failed with code 101
mag 21 20:19:40 msi cosmic-session[1781]: /nix/store/sybwmbl6dcqwjfppq6br5h98c6nyg3m9-xdg-desktop-portal-cosmic-1.0.0-alpha.7/libexec/xdg-desktop-portal-cosmic exited with error 101
```
The portal exited with code 101, though I'm not sure what `101` return code means.

```
mag 21 20:19:40 msi cosmic-session[1781]: draining stdin receiver before restarting process
mag 21 20:19:40 msi cosmic-session[1781]: sleeping for 4ms before restarting process /nix/store/sybwmbl6dcqwjfppq6br5h98c6nyg3m9-xdg-desktop-portal-cosmic-1.0.0-alpha.7/libexec/xdg-desktop-portal-cosmic (restart 2)
mag 21 20:19:40 msi systemd[1745]: xdg-desktop-portal-cosmic.scope: Consumed 2.960s CPU time, 4.2G memory peak.
mag 21 20:19:40 msi cosmic-session[1781]: sending 2 fds
mag 21 20:19:40 msi cosmic-session[1781]: restarted process ' WAYLAND_DISPLAY=wayland-1 DISPLAY=:1 XDG_SESSION_TYPE=wayland WAYLAND_SOCKET=81 PORTAL_WAYLAND_SOCKET=83 /nix/store/sybwmbl6dcqwjfppq6br5h98c6nyg3m9-xdg-desktop-portal-cosmic-1.0.0-alpha.7/libexec/xdg-desktop-portal-cosmic ', now at 3 restarts
mag 21 20:19:40 msi systemd[1745]: Started xdg-desktop-portal-cosmic.scope.
```
The portal was restarted. That is why it was reported as "running" in `d-spy`.

You mentioned running Nvidia graphics. While that felt crucial information at the time of reading your comment, I tried reproducing this on my Nvidia system (RTX 3070, open DKMS, desktop ryzen 9) as well but I couldn't reproduce your crash.

Beyond this, I'm not sure. Sorry about that. That said, I've requested someone to take a look at this issue. Please wait until they either chime into this thread or I get back to you with a reply.
