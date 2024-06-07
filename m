From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: feishu now has compatibility issues under some Wayland sessions
Date: Fri, 07 Jun 2024 15:32:12 +0000
Message-ID: <318035.c2155075848@nixpkgs.nixlore.dev>
In-Reply-To: <318035@nixpkgs.nixlore.dev>
References: <318035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318035#issuecomment-2155075848
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On KDE, just unsetting `NIXOS_OZONE_WL` worked for me. I think the bug with Fcitx5 on Hyprland is an entirely different problem, down to the fact that somehow GTK3 tries to load an IM module from a null pointer when `GTK_IM_MODULE` is set to `wayland`. I ran into that problem a long time ago when I was still using Hyprland with 1Password, and it's the exact same problem. I think I even filed a bug in Chromium's bug tracker about it, lemme see if I can find it

Regardless, Feishu not supporting native Wayland *at all* is a problem that has to be brought up to upstream. Until they could fix it, we should remove the check in the wrapper script that enables `--ozone-platform-hint=auto` so that people who set `NIXOS_OZONE_WL` globally wouldn't just have the app crash on them.

EDIT: Found it: https://issues.chromium.org/issues/40940005
