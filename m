From: "js6pak" <js6pak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gpu-screen-recorder{,-gtk}: add passthru.updateScript, update
Date: Sun, 11 May 2025 16:20:52 +0000
Message-ID: <367552.c2869965154@nixpkgs.nixlore.dev>
In-Reply-To: <367552@nixpkgs.nixlore.dev>
References: <367552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367552#issuecomment-2869965154
X-GitHub-Login: js6pak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have added `cap_sys_nice` back (6480b974fb06df577a7a40ab9a7768477b16e940) since `5.5.2` is supposed to fix the issue it caused for portal capture, but it still doesn't work for me.
```
❯ ./result/bin/gpu-screen-recorder --list-capture-options /dev/dri/card0 amd
DP-1|3840x2160
DP-2|2560x1440
region
portal

❯ /run/wrappers/bin/gpu-screen-recorder --list-capture-options /dev/dri/card0 amd
DP-1|3840x2160
DP-2|2560x1440
region
gsr error: gsr_dbus_call_screencast_method: failed with error: Portal operation not allowed: Unable to open /proc/440809/root
gsr error: gsr_dbus_screencast_create_session: failed to setup ScreenCast session. Make sure you have a desktop portal running with support for the ScreenCast interface and that the desktop portal matches the Wayland compositor you are running.
gsr error: gsr_dbus_client_screencast_create_session: server return error: Failed to handle request (-1)
```

I guess that's caused by our security wrappers making the capabilities ambient?
https://github.com/NixOS/nixpkgs/blob/c5427604c76fa5a4bf33f113fe54e4a3f64e1e8d/nixos/modules/security/wrappers/wrapper.c#L199
