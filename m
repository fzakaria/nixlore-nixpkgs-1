From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/xserver: keyboard compilation relies on the presence of `/bin/sh`
Date: Fri, 17 Oct 2025 09:15:59 +0000
Message-ID: <419829.c3414572148@nixpkgs.nixlore.dev>
In-Reply-To: <419829@nixpkgs.nixlore.dev>
References: <419829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419829#issuecomment-3414572148
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@acid-bong I run a system without `/bin/sh` and `/usr/bin/env`, see [this overlay](https://github.com/stephen-huan/nixos-config/blob/master/overlays/nobinsh.nix), [these](https://github.com/stephen-huan/nixos-config/blob/master/nixos/_common/nobinsh.nix) [nixos modules](https://github.com/stephen-huan/nixos-config/blob/master/nixos/_common/environment.nix), and this [glibc](https://github.com/stephen-huan/nixos-config/blob/master/overlays/gcc.nix).

I don't have a problem with `xkbcomp`, it's just `xorgserver` that needs to be patched (and `xrdb` recompiled with the new glibc). `journalctl --boot` shows

```
(**) Option "xkb_layout" "us"
(WW) Option "xkb_variant" requires a string value
(**) Option "xkb_options" "terminate:ctrl_alt_bksp"
The XKEYBOARD keymap compiler (xkbcomp) reports:
> Warning:          Could not resolve keysym XF86RefreshRateToggle
> Warning:          Could not resolve keysym XF86Accessibility
> Warning:          Could not resolve keysym XF86DoNotDisturb
Errors from xkbcomp are not fatal to the X server
```

so indeed I am using `xkbcomp` (and have a `/etc/X11/xorg.conf.d/00-keyboard.conf`).

I would be happy to upstream my patches to nixpkgs but there didn't seem to be much interest at the time. Would you or @rnhmjoj review a PR if I did? (The patches would just remove direct references to `/bin/sh`, but as long as we have a glibc that depends on `/bin/sh` things could still depend on `/bin/sh` transitively).

(the tip about `/usr/bin/env` is cool btw, I've never seen that before!)
