From: "detroyejr" <detroyejr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plex-desktop: Unable to utilize hardware acceleration for decoding
Date: Wed, 12 Feb 2025 20:20:05 +0000
Message-ID: <379807.c2654757711@nixpkgs.nixlore.dev>
In-Reply-To: <379807@nixpkgs.nixlore.dev>
References: <379807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379807#issuecomment-2654757711
X-GitHub-Login: detroyejr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After a little more investigation, the nvidia issue and your cursor issue may actually be related.

On my system, `QT_QPA_PLATFORM=wayland` works with my iGPU but not with Nvidia. My mouse cursor looks fine.

With `QT_QPA_PLATFORM=xcb` iGPU and GPU work correctly, but the the cursor theme changes. The flatpak does this too.

I'm going to set the default in the startup script to `QT_QPA_PLATFORM=xcb` to maximize hardware compatibility, but you might get some mileage out of tweaking that environment variable. Not sure if Gnome is on wayland, but there might be some other value that will respect your cursor theme or figure out if there's an xcb specific setting.

The easiest way to set this is to override the [`extraEnv` option](https://github.com/detroyejr/dotfiles/blob/146072e01bb995629bb5c97d4b7b7c9736f0ce09/nix/window/hyprland/default.nix#L375). It should override the default during startup.

For example:

```
plex-desktop.override {
  extraEnv = { QT_QPA_PLATFORM="wayland"; };
}
```
