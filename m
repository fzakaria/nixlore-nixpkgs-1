From: "alyraffauf" <alyraffauf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webcord: pass --enable-wayland-ime to electron under wayland session with NIXOS_OZONE_WL=1
Date: Mon, 03 Jun 2024 22:16:57 +0000
Message-ID: <316993.c2146220500@nixpkgs.nixlore.dev>
In-Reply-To: <316993@nixpkgs.nixlore.dev>
References: <316993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316993#issuecomment-2146220500
X-GitHub-Login: alyraffauf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> afaik `--enable-wayland-ime` only works with `zwp_text_input_v1`, while sway was specifically called out [as an example here](https://issues.chromium.org/issues/40113488) of a compositor that only supports v3, and chromium devs have explicitly said (due to some design decisions and usecases around ChromiumOS) that they intend to stick to v1 for the foreseeable future.
> 
> I don't know how up-to-date this other (unofficial) site (wayland.app) is, but you can see the support tables for [`zwp_input_method_v1`](https://wayland.app/protocols/input-method-unstable-v1#compositor-support) and [`zwp_text_input_manager_v3`](https://wayland.app/protocols/text-input-unstable-v3#compositor-support). If that's still the case, I don't see how this would work in sway.
> 
> And fwiw, I've never gotten Fcitx5 to work in any Ozone Wayland app, ever (again, only tested on sway).

This works for me with squeekboard running in the background, it summons the keyboard as expected and I'm able to type text. That's on Hyprland. It also works with kwin, and it's been part of my workflow on hyprland for a couple weeks now. That said, I haven't got it working with Qt apps on Hyprland (just GTK/Electron), but maliit does work with Qt/GTK/Electron apps on plasma. On Sway, it doesn't work either way.

PR has been updated to pass `--enable-wayland-ime` if NIXOS_OZONE_WL=1 is set.

EDIT: you're right about sway, oops. But it doesn't work either way on sway, so this isn't a regression.
