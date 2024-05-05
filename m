From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/plasma6: add CAP_SYS_NICE for kwin_wayland
Date: Sun, 05 May 2024 18:57:42 +0000
Message-ID: <309318.c2094912813@nixpkgs.nixlore.dev>
In-Reply-To: <309318@nixpkgs.nixlore.dev>
References: <309318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309318#issuecomment-2094912813
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think the wrapper is enough, it needs to also be added to the systemd units to actually run the right thing.

The description of the PR is what I observed in my plasma6 session, thus I'm sure it's working.

> This makes kwin_wayland successfully gain SCHED_RR priority, which significantly improves the rendering lag, ie. cursor movement and desktop animations, under heavy CPU load like on compilation.

Currently the systemd unit `plasma-kwin_wayland.service` points to `${kwin}/bin/kwin_wayland_wrapper --xwayland`. The wrapper is not privileged but it calls `kwin_wayland --wayland-fd [..] --socket [..] [..more complex flags]` [here](https://invent.kde.org/plasma/kwin/-/blob/v6.0.4/src/helpers/wayland_wrapper/kwin_wrapper.cpp#L94) using a non-absolute path. The main process is found in the wrapper and gets capabilities correctly.

Do you think it's unexpected to work in this way, and we should patch the path in kwin_wayland_wrapper to call `/run/wrappers/bin/kwin_wayland`? But that will make `kwin` not working without the plasma NixOS module enabled or outside NixOS.
